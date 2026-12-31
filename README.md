# Table Tennis API: R client

The official R client for the [Table Tennis API](https://tabletennisapi.com): table tennis results with every game score, live scores, point by point, tournament draws, league tables, world rankings, players and head to head, from the world tour to the daily leagues.

[Website](https://tabletennisapi.com) · [Documentation](https://tabletennisapi.com/documentation) · [Get a free key](https://tabletennisapi.com/signup) · [Plans](https://tabletennisapi.com/pricing) · [Support](https://tabletennisapi.com/support)

```r
library(tabletennisapi)

tt_key("your key")
m <- tt_matches_yesterday(max = 100)
if (nrow(m)) data.frame(event = m$event.name, players = vapply(m$sides, function(s) paste(s$name, collapse = " v "), ""), score = paste0(m$score.a, "-", m$score.b))
```

That runs on the free key.

## Contents

- [What the data covers](#what-the-data-covers)
- [Install](#install)
- [Quick start](#quick-start)
- [What the free key opens](#what-the-free-key-opens)
- [Recipes](#recipes): [find a player](#find-a-player) · [head to head](#head-to-head) · [a player's figures](#a-players-figures) · [a tournament draw](#a-tournament-draw) · [live scores](#live-scores) · [point by point](#point-by-point) · [world rankings](#world-rankings) · [a league table](#a-league-table) · [keep a copy current](#keep-a-copy-current) · [count and chart](#count-and-chart)
- [Every endpoint](#every-endpoint)
- [Paging](#paging)
- [Errors](#errors)
- [Limits and retries](#limits-and-retries)
- [Settings](#settings)
- [Questions](#questions)

## What the data covers

| | |
|---|---|
| **World tour** | Senior and youth events with players and every game score since December 2024, and the calendar back to November 2021 |
| **Daily leagues** | Setka Cup, TT Elite Series, TT Cup and Czech Liga Pro, some of them since 2018 |
| **Club leagues** | The T.League for men and women, the Bundesliga and the German Cup, with league tables |
| **Points** | Every score in every game with who served, for matches that hold it |
| **Live** | Matches in play with the game in progress, read about every 10 seconds |
| **Draws** | Knockout brackets with byes and next matches, group tables and qualifying |
| **Rankings** | World rankings by week for singles, doubles, youth and para lists |
| **Players** | Profiles, records by discipline, figures over any set of matches, and head to head |

How much a match holds differs from league to league. `tt_database_coverage()` counts it, for a league, a season, an event or a range of dates.

## Install

```r
install.packages("remotes")
remotes::install_github("Table-Tennis-API/r-sdk")
```

R 4.0 or newer. It uses [curl](https://cran.r-project.org/package=curl) and [jsonlite](https://cran.r-project.org/package=jsonlite), and nothing else.

## Quick start

1. Get a [free key](https://tabletennisapi.com/signup). No card is needed.
2. Give it once in each session with `tt_key("your key")`, or keep it as `TABLE_TENNIS_API_KEY` in your `.Renviron` file.
3. Ask for something:

```r
library(tabletennisapi)

m <- tt_matches_list("2026-12-24", league = "setka-cup")
data.frame(start = m$start_time, status = m$status, players = vapply(m$sides, function(s) paste(s$name, collapse = " v "), ""))
```

Lists come back as data frames. What the API nests is laid flat, so the name of the event is in the column `event.name`. The two sides of a match and its games are small data frames in the columns `sides` and `games`. A single record comes back as a named list:

```r
player <- tt_players_get("pl_9gf3pw6t")
player$name                              # "Wang Yidi"

matches <- tt_players_matches("pl_9gf3pw6t")
matches$sides[[1]]$name                  # the two sides of her last match
meta(matches)$next_cursor                # where the next page starts
tt_limits()$quota_remaining              # calls left today
```

Every function has its own help page, such as `?tt_matches_list`. What a call must have goes first, and everything else is an argument with the API's own name. Dates can be text or a `Date`.

There are more ready-to-run scripts in [`examples/`](examples).

## What the free key opens

The calls marked **Free** in [the table below](#every-endpoint), at 50 calls a day and 10 a minute. Matches on it run from yesterday to the calendar ahead, and some details of a match may be left empty. World rankings, player profiles and events are open too.

A call your plan does not reach is an error of the class `tt_upgrade_required`, which says what opens it.

## Recipes

### Find a player

```r
tt_players_list("wang", country = "CHN", max = 10)[, c("id", "name", "country")]
```

Every match gives the same ids, so you only look one up once.

### Head to head

```r
meetings <- tt_players_head_to_head("pl_9gf3pw6t", "pl_ccrw3f2k", max = Inf)
unlist(meta(meetings)$summary[c("played", "wins_a", "wins_b")])
meetings[, c("date", "event.name", "round_name", "score.a", "score.b")]
meetings$games[[1]][, c("a", "b")]       # every game of the last one
```

### A player's figures

```r
stats <- tt_players_stats("pl_9gf3pw6t", last_n = 50)
unlist(stats$matches[c("won", "played")])
c(won = stats$deciding_games_won, played = stats$deciding_games_played)

against <- tt_players_stats("pl_9gf3pw6t", opponent_id = "pl_ccrw3f2k")      # one player only
top <- tt_players_stats("pl_9gf3pw6t", discipline = "WS", tier = 1)          # singles at the top events
```

### A tournament draw

```r
draw <- tt_events_draw("ev_rfbr6jms", "WS", player_id = "pl_9gf3pw6t")
m <- draw$knockout
data.frame(round = m$round_name, players = vapply(m$sides, function(s) paste(s$name, collapse = " v "), ""))
draw$path[, c("round", "result")]        # her way through it
```

### Live scores

```r
live <- tt_matches_live()
if (nrow(live)) live[, c("event.name", "score.a", "score.b")]
```

The names are in the column `sides`, and `meta(live)$seconds_behind` says how old the scores are.

### Point by point

```r
held <- tt_matches_list("2026-12-23", has_points = TRUE, max = 1)
points <- tt_matches_points(held$id)
head(points[, c("game", "a", "b", "server")])

# The lead through the first game
first <- points[points$game == 1, ]
plot(first$a - first$b, type = "s", xlab = "Point", ylab = "Lead")
```

### World rankings

```r
head(tt_rankings_list("WS")[, c("rank", "player.name", "points")], 10)

then <- tt_rankings_list("MS", date = "2026-12-01")                 # the list that stood that day
pairs <- tt_rankings_list("XD", doubles = "pair")                   # pairs ranked together

weeks <- tt_players_rankings("pl_9gf3pw6t", discipline = "WS", max = 52)
plot(rev(weeks$rank), type = "s", ylim = rev(range(weeks$rank)), xlab = "Week", ylab = "World ranking")
```

### A league table

```r
season <- tt_events_list(league = "t-league-men")$id[1]
tt_events_standings(season)[, c("rank", "team.name", "league_points", "won", "lost")]
```

### Keep a copy current

```r
changes <- tt_database_changes(Sys.time() - 6 * 3600, type = "match", max = 200)
if (nrow(changes)) head(changes[, c("changed_at", "action", "id")])
since <- meta(changes)$next_since        # pass it next time
```

### Count and chart

```r
m <- tt_players_matches("pl_9gf3pw6t", discipline = "WS", max = 100)
sort(table(m$event.name), decreasing = TRUE)[1:3]

# How often the first game went to 10-10 or beyond
first <- vapply(m$games, function(g) if (length(g$a)) min(g$a[1], g$b[1]) else NA_real_, 0)
mean(first >= 10, na.rm = TRUE)
```

## Every endpoint

The 21 endpoints here each link to their own page in the documentation, with every parameter. **Live or Archive** is either paid plan, for the dates it reads. Complete opens everything.

### Matches and live scores

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `tt_matches_list()` | [`GET /v1/matches`](https://tabletennisapi.com/documentation/endpoints/matches) | Matches on a day, or between two days up to 31 apart | Free |
| `tt_matches_get()` | [`GET /v1/matches/{id}`](https://tabletennisapi.com/documentation/endpoints/match) | One match: players, every game, length, table, timeouts and cards, each side's world rank that day and its form | Free |
| `tt_matches_points()` | [`GET /v1/matches/{id}/points`](https://tabletennisapi.com/documentation/endpoints/match-points) | Every score in every game, with who served | Free |
| `tt_matches_statistics()` | [`GET /v1/matches/{id}/statistics`](https://tabletennisapi.com/documentation/endpoints/match-statistics) | Points won on serve and return, the longest run and games won from 10-10, over the match or one game | Live or Archive |
| `tt_matches_yesterday()` | [`GET /v1/results/yesterday`](https://tabletennisapi.com/documentation/endpoints/results-yesterday) | Every match finished yesterday | Free |
| `tt_matches_live()` | [`GET /v1/live`](https://tabletennisapi.com/documentation/endpoints/live) | Matches being played now, with the game in progress, read about every 10 seconds | Live |

### Events

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `tt_events_list()` | [`GET /v1/events`](https://tabletennisapi.com/documentation/endpoints/events) | Past, running and scheduled events, newest first | Free |
| `tt_events_get()` | [`GET /v1/events/{id}`](https://tabletennisapi.com/documentation/endpoints/event) | One event: dates, venue, and its disciplines with match counts | Free |
| `tt_events_matches()` | [`GET /v1/events/{id}/matches`](https://tabletennisapi.com/documentation/endpoints/event-matches) | An event's matches, in order of play | Free |
| `tt_events_draw()` | [`GET /v1/events/{id}/draw`](https://tabletennisapi.com/documentation/endpoints/event-draw) | One draw: the knockout bracket, the group tables and any qualifying | Live or Archive |
| `tt_events_standings()` | [`GET /v1/events/{id}/standings`](https://tabletennisapi.com/documentation/endpoints/event-standings) | The table of a club league season | Live or Archive |

### Players

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `tt_players_list()` | [`GET /v1/players`](https://tabletennisapi.com/documentation/endpoints/players) | Players by part of a name, by country, or all of them | Free |
| `tt_players_get()` | [`GET /v1/players/{id}`](https://tabletennisapi.com/documentation/endpoints/player) | A player's country, birth date, record by discipline and world ranks | Free |
| `tt_players_matches()` | [`GET /v1/players/{id}/matches`](https://tabletennisapi.com/documentation/endpoints/player-matches) | A player's matches, newest first, singles and doubles | Live or Archive |
| `tt_players_stats()` | [`GET /v1/players/{id}/stats`](https://tabletennisapi.com/documentation/endpoints/player-stats) | Matches, games and points won and lost, over any set of matches | Live or Archive |
| `tt_players_rankings()` | [`GET /v1/players/{id}/rankings`](https://tabletennisapi.com/documentation/endpoints/player-rankings) | A player's world ranking week by week, newest first | Live or Archive |
| `tt_players_head_to_head()` | [`GET /v1/h2h/{a}/{b}`](https://tabletennisapi.com/documentation/endpoints/h2h) | Every meeting of two players, with the record in `meta(x)$summary` | Live or Archive |

### World rankings

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `tt_rankings_list()` | [`GET /v1/rankings`](https://tabletennisapi.com/documentation/endpoints/rankings) | The top 100 of a list, with points and movement: this week's, or by `week` (`2026-41`) or `date` | Free |

### Coverage and changes

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `tt_database_coverage()` | [`GET /v1/coverage`](https://tabletennisapi.com/documentation/endpoints/coverage) | How many matches a league, season, event or range of dates holds, and how many have game scores and points | Free |
| `tt_database_changes()` | [`GET /v1/changes`](https://tabletennisapi.com/documentation/endpoints/changes) | What was added, finished, moved, corrected or removed since a time, oldest first | Live or Archive |

### Your key

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `tt_account_usage()` | [`GET /v1/usage`](https://tabletennisapi.com/documentation/endpoints/usage) | The plan, calls used today, the limits and the dates it reads | Free |

## Paging

Lists come up to 50 rows a page. `max` says how many rows you want in all, and the pages are read and joined for you:

```r
tt_players_matches("pl_9gf3pw6t")                  # one page
tt_players_matches("pl_9gf3pw6t", max = 100)       # the last 100
every <- tt_players_matches("pl_9gf3pw6t", max = Inf)
```

Each page is one call.

## Errors

Every error has the class `tt_error`, and one more that says what went wrong, so `tryCatch` can tell them apart. Those the API sends also carry `status`, `code`, a more exact `error$reason`, and `docs`, a link that explains it.

| Class | When |
|---|---|
| `tt_unauthorized` | No key, or one the API does not know |
| `tt_upgrade_required` | The endpoint or the dates are on a bigger plan |
| `tt_not_found` | Nothing has that id |
| `tt_invalid` | A parameter is missing, malformed or unknown; the message names it |
| `tt_rate_limited` | Too many calls this minute, and the retries ran out |
| `tt_quota_exceeded` | The day's calls are spent. They start again at 00:00 UTC |
| `tt_server_error` | Something went wrong on the API's side |
| `tt_no_answer` | No answer came back |

```r
match <- tryCatch(
  tt_matches_get("mt_aw2ty7yt"),
  tt_not_found = function(e) NULL,
  tt_upgrade_required = function(e) {
    message(conditionMessage(e))
    NULL
  }
)
```

The API's own list is on the [errors page](https://tabletennisapi.com/documentation/errors).

## Limits and retries

- Over the minute's limit, the client waits as long as the API asks, then tries again.
- Server errors and lost connections are tried twice more, with a growing wait.
- A spent quota, a bad request or a missing plan is an error at once.
- `tt_limits()` holds the limits from the last answer, and `tt_account_usage()` reads them in full without counting as a call.

The limits for each plan are on the [plans page](https://tabletennisapi.com/pricing).

## Settings

```r
options(
  tt.timeout = 30,            # seconds for one call
  tt.max_retries = 2,
  tt.max_retry_delay = 60     # a longer wait is an error instead
)
```

Any path can also be asked for directly: `tt_get("/v1/players/{id}/stats", list(id = "pl_9gf3pw6t"))`.

## Questions

**Is there a free table tennis API?** Yes. A [free key](https://tabletennisapi.com/signup) reads yesterday's results, today's matches and the calendar ahead, with the world rankings and player profiles, and no card.

**Does it have live table tennis scores?** Yes, on the Live and Complete plans, through `tt_matches_live()`.

**Does it cover Setka Cup, TT Cup and Czech Liga Pro?** Yes, with TT Elite Series, the T.League and the Bundesliga. Pass `league = "setka-cup"` and so on.

**Does it cover women's and doubles events?** Yes. `discipline` is `WS`, `WD` or `XD`, and `MS` or `MD` for the men.

**Does it have youth and para table tennis?** Yes. Youth matches carry an age group from U11 to U19, and para matches a class.

**Can I use it with the tidyverse?** Yes. Lists are ordinary data frames, so they go straight into dplyr and ggplot2. A column that holds small data frames, such as `sides`, opens up with `tidyr::unnest()`.

**Is there a Python, JavaScript or PHP version?** Yes: [Python](https://github.com/Table-Tennis-API/python-sdk), [JavaScript](https://github.com/Table-Tennis-API/javascript-sdk) and [PHP](https://github.com/Table-Tennis-API/php-sdk).

**Can an AI assistant use it?** Yes. The API has its own [MCP server](https://tabletennisapi.com/mcp) for Claude and other assistants.

**Something is wrong or missing.** For the data or your account, use the [support page](https://tabletennisapi.com/support). For this client, open an [issue](https://github.com/Table-Tennis-API/r-sdk/issues).

## Licence

The code is MIT licensed, see [LICENSE](LICENSE). The data is under the [API's terms](https://tabletennisapi.com/terms).
