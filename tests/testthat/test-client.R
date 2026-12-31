# The answers come from here, so the tests need no network and no key.
ns <- asNamespace("tabletennisapi")
the <- ns$the
plain <- "https://x.test"

reset <- function() {
  options(tt.base_url = NULL)
  the$key <- NULL
  the$sleep <- Sys.sleep
}

answers <- function(...) {
  queue <- list(...)
  asked <- new.env()
  asked$urls <- character()
  asked$waits <- numeric()
  fake <- function(url, handle) {
    asked$urls <- c(asked$urls, url)
    n <- min(length(asked$urls), length(queue))
    a <- if (is.function(queue[[1]])) queue[[1]](url) else queue[[n]]
    if (is.null(a)) stop("Connection was reset")
    heads <- c("HTTP/1.1 200 OK", paste0(names(a$headers), ": ", unlist(a$headers)))
    list(status_code = a$status, content = charToRaw(enc2utf8(a$body)), headers = charToRaw(paste0(paste(heads, collapse = "\r\n"), "\r\n\r\n")))
  }
  the$key <- "key_test_only"
  the$sleep <- function(s) asked$waits <- c(asked$waits, s)
  frame <- parent.frame()
  testthat::local_mocked_bindings(curl_fetch_memory = fake, .package = "curl", .env = frame)
  options(tt.base_url = plain)
  do.call(on.exit, list(quote(reset()), add = TRUE), envir = frame)
  asked
}
ok <- function(data, meta = "{}", ...) list(status = 200, body = paste0("{\"data\":", data, ",\"meta\":", meta, "}"), headers = list(...))
no <- function(status, code, ..., more = "") {
  list(status = status, body = sprintf("{\"error\":{\"code\":\"%s\",\"message\":\"Said %s.\",\"docs\":\"https://docs.test\"%s}}", code, code, more), headers = list(...))
}

test_that("rows become a data frame with what is nested laid flat", {
  asked <- answers(ok("[{\"id\":\"a\",\"winner\":{\"name\":\"Müller\"},\"n\":1},{\"id\":\"b\",\"winner\":null,\"n\":null}]", "{\"count\":2}", `x-ratelimit-remaining` = "9", `x-quota-remaining` = "49"))
  got <- tt_matches_list()
  expect_s3_class(got, "data.frame")
  expect_equal(got$winner.name, c("Müller", NA))
  expect_equal(got$n, c(1, NA))
  expect_equal(meta(got)$count, 2)
  expect_equal(tt_limits()$remaining, 9)
  expect_equal(tt_limits()$quota_remaining, 49)
  expect_null(tt_limits()$limit)
})

test_that("a record becomes a named list, and an empty list an empty data frame", {
  answers(ok("{\"id\":\"a\",\"many\":[{\"x\":1},{\"x\":2}],\"none\":[],\"deep\":{\"y\":true}}"), ok("[]"))
  got <- tt_matches_get("id_1")
  expect_equal(got$id, "a")
  expect_equal(got$many$x, c(1, 2))
  expect_length(got$none, 0)
  expect_true(got$deep$y)
  empty <- tt_matches_list()
  expect_s3_class(empty, "data.frame")
  expect_equal(nrow(empty), 0)
})

test_that("dates, logicals, blanks and odd letters are sent as the API reads them", {
  ask <- ns$build_url
  options(tt.base_url = plain)
  at <- as.POSIXct("2026-01-02 23:04:05", tz = "UTC")
  expect_equal(ask("/v1/x/{id}/y", list(id = "a/b c", from = as.Date("2026-01-02"), since = at, women = FALSE, limit = 100000, many = c("a", "b"), q = NULL)),
    "https://x.test/v1/x/a%2Fb%20c/y?from=2026-01-02&since=2026-01-02T23%3A04%3A05Z&women=false&limit=100000&many=a%2Cb")
  expect_error(ask("/v1/x/{id}", list()), "id is required")
  expect_error(ask("/v1/x/{id}", list(id = "")), "id is required")
  options(tt.base_url = NULL)
})

test_that("max reads as many pages as it needs, and no more", {
  asked <- answers(
    ok("[{\"n\":1},{\"n\":2}]", "{\"next_cursor\":\"b\"}"), ok("[{\"n\":3,\"extra\":1}]", "{\"next_cursor\":\"c\"}"), ok("[{\"n\":4}]", "{\"next_cursor\":null}")
  )
  got <- tt_matches_list(from = "2026-01-01", page = 1, max = Inf)
  expect_equal(got$n, 1:4)
  expect_equal(got$extra, c(NA, NA, 1, NA))
  expect_match(asked$urls[2], "?from=2026-01-01&cursor=b", fixed = TRUE)
  asked <- answers(ok("[{\"n\":1},{\"n\":2}]", "{\"next_cursor\":\"b\"}"))
  expect_equal(tt_matches_list(max = 1)$n, 1)
  expect_length(asked$urls, 1)
  expect_error(tt_matches_list(max = 0), "max is")
})

test_that("lists that count their pages, and rows beside other details, are walked too", {
  asked <- answers(ok("[{\"n\":1}]", "{\"next_page\":2}"), ok("[{\"n\":2}]", "{\"next_page\":null}"))
  expect_equal(tt_matches_list(max = Inf)$n, 1:2)
  expect_match(asked$urls[2], "page=2")
  answers(ok("{\"total\":2,\"knockout\":[{\"n\":1}]}", "{\"next_cursor\":\"b\"}"), ok("{\"total\":2,\"knockout\":[{\"n\":2}]}"))
  got <- tt_get("/v1/any", max = Inf)
  expect_equal(got$knockout$n, 1:2)
  expect_equal(got$total, 2)
})

test_that("a cursor that never moves on does not loop for ever", {
  asked <- answers(function(url) if (grepl("cursor", url)) ok("[]", "{\"next_cursor\":\"y\"}") else ok("[{\"n\":1}]", "{\"next_cursor\":\"y\"}"))
  expect_equal(tt_matches_list(max = Inf)$n, 1)
  expect_length(asked$urls, 2)
})

for (x in list(
  list(401, "unauthorized", "unauthorized"), list(403, "upgrade_required", "upgrade_required"), list(404, "not_found", "not_found"),
  list(400, "bad_request", "invalid"), list(422, "invalid", "invalid"), list(429, "quota_exceeded", "quota_exceeded"), list(302, "moved", "refused")
)) {
  test_that(paste(x[[1]], x[[2]], "is an error at once"), {
    asked <- answers(no(x[[1]], x[[2]], `retry-after` = "1", more = ",\"plan_needed\":\"archive\""))
    e <- tryCatch(tt_account_usage(), tt_error = identity)
    expect_s3_class(e, paste0("tt_", x[[3]]))
    expect_equal(list(e$status, e$code, e$docs, conditionMessage(e), e$plan_needed), list(x[[1]], x[[2]], "https://docs.test", paste0("Said ", x[[2]], "."), "archive"))
    expect_length(asked$urls, 1)
  })
}

test_that("the minute's limit is waited out, unless that takes too long", {
  asked <- answers(no(429, "rate_limited", `retry-after` = "7"), ok("[]"))
  tt_account_usage()
  expect_equal(asked$waits, 7)
  asked <- answers(no(429, "rate_limited", `retry-after` = "120"))
  expect_error(tt_account_usage(), class = "tt_rate_limited")
  expect_length(asked$waits, 0)
})

test_that("server errors and lost connections are tried twice more", {
  asked <- answers(no(500, "oops"), NULL, ok("[]"))
  tt_account_usage()
  expect_length(asked$urls, 3)
  expect_true(asked$waits[1] >= 0.5 && asked$waits[2] >= 1)
  asked <- answers(list(status = 502, body = "<html>", headers = list()))
  expect_error(tt_account_usage(), class = "tt_server_error")
  expect_length(asked$urls, 3)
  answers(NULL)
  expect_error(tt_account_usage(), class = "tt_no_answer")
})

test_that("an answer that is not the API is refused", {
  for (body in c("<html>", "null", "[]", "{}")) {
    answers(list(status = 200, body = body, headers = list()))
    expect_error(tt_account_usage(), class = "tt_bad_answer")
  }
})

test_that("a key is needed, and is never shown", {
  before <- Sys.getenv("TABLE_TENNIS_API_KEY", NA)
  Sys.setenv(TABLE_TENNIS_API_KEY = "")
  the$key <- NULL
  expect_error(tt_account_usage(), "No API key")
  expect_output(print(tt_key("key_secret")), "TRUE")
  the$key <- NULL
  Sys.setenv(TABLE_TENNIS_API_KEY = "key_secret")
  expect_true(tt_key())
  if (is.na(before)) Sys.unsetenv("TABLE_TENNIS_API_KEY") else Sys.setenv(TABLE_TENNIS_API_KEY = before)
})

test_that("every endpoint is asked for by its own path, with every parameter it takes", {
  endpoints <- jsonlite::fromJSON("endpoints.json", simplifyVector = FALSE)
  asked <- answers(ok("[]"))
  for (e in endpoints) {
    f <- getExportedValue("tabletennisapi", e$call)
    given <- lapply(e$params, function(p) paste0("v-", p))
    names(given) <- unlist(e$params)
    first <- unname(given[unlist(e$required)])
    do.call(f, c(first, given[setdiff(names(given), unlist(e$required))]))
    url <- utils::tail(asked$urls, 1)
    path <- e$path
    for (p in unlist(e$params)) path <- sub(paste0("{", p, "}"), paste0("v-", p), path, fixed = TRUE)
    left <- setdiff(unlist(e$params), regmatches(e$path, gregexpr("(?<=\\{)\\w+", e$path, perl = TRUE))[[1]])
    expect_equal(sub("\\?.*", "", url), paste0(plain, path), info = e$call)
    query <- if (grepl("?", url, fixed = TRUE)) strsplit(sub(".*\\?", "", url), "&")[[1]] else character()
    expect_setequal(query, if (length(left)) paste0(left, "=v-", left) else character())
  }
  has <- setdiff(getNamespaceExports("tabletennisapi"), c("meta", "tt_get", "tt_key", "tt_limits"))
  expect_setequal(has, vapply(endpoints, function(e) e$call, ""))
})

test_that("the two sides of a match are a small data frame in their column", {
  answers(ok("[{\"id\":\"m1\",\"sides\":[{\"name\":\"A\"},{\"name\":\"B\"}],\"score\":{\"a\":3,\"b\":1}},{\"id\":\"m2\",\"sides\":[{\"name\":\"C\"},{\"name\":null}],\"score\":null}]"))
  got <- tt_matches_list("2026-12-24")
  expect_equal(vapply(got$sides, function(s) paste(s$name, collapse = " v "), ""), c("A v B", "C v NA"))
  expect_equal(got$score.a, c(3, NA))
})

test_that("a time goes in UTC, and a day as a day", {
  asked <- answers(ok("[]"))
  tt_database_changes(as.POSIXct("2026-01-02 06:30:00", tz = "Asia/Bangkok"))
  tt_matches_list(as.Date("2026-01-02"), has_points = TRUE)
  expect_equal(asked$urls, paste0(plain, c("/v1/changes?since=2026-01-01T23%3A30%3A00Z", "/v1/matches?date=2026-01-02&has_points=true")))
})
