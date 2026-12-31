# Every endpoint of the Table Tennis API, one function each.

# Matches: Results, game scores, points and live scores.

tt_matches_list <- function(date = NULL, from = NULL, to = NULL, league = NULL, season = NULL, round = NULL,
                            discipline = NULL, age_group = NULL, tier = NULL, status = NULL, has_points = NULL,
                            country = NULL, sort = NULL, updated_since = NULL, per_page = NULL, page = NULL,
                            cursor = NULL, max = NULL) {
  tt_get("/v1/matches", list(date = date, from = from, to = to, league = league, season = season, round = round,
    discipline = discipline, age_group = age_group, tier = tier, status = status, has_points = has_points,
    country = country, sort = sort, updated_since = updated_since, per_page = per_page, page = page,
    cursor = cursor), max = max)
}

tt_matches_get <- function(match_id) {
  tt_get("/v1/matches/{id}", list(id = match_id))
}

tt_matches_points <- function(match_id) {
  tt_get("/v1/matches/{id}/points", list(id = match_id))
}

tt_matches_statistics <- function(match_id, game = NULL) {
  tt_get("/v1/matches/{id}/statistics", list(id = match_id, game = game))
}

tt_matches_yesterday <- function(league = NULL, discipline = NULL, per_page = NULL, page = NULL, cursor = NULL,
                                 max = NULL) {
  tt_get("/v1/results/yesterday", list(league = league, discipline = discipline, per_page = per_page, page = page,
    cursor = cursor), max = max)
}

tt_matches_live <- function(league = NULL, discipline = NULL) {
  tt_get("/v1/live", list(league = league, discipline = discipline))
}

# Events: Tournaments and league seasons.

tt_events_list <- function(q = NULL, from = NULL, to = NULL, league = NULL, season = NULL, country = NULL,
                           tier = NULL, per_page = NULL, page = NULL, cursor = NULL, max = NULL) {
  tt_get("/v1/events", list(q = q, from = from, to = to, league = league, season = season, country = country,
    tier = tier, per_page = per_page, page = page, cursor = cursor), max = max)
}

tt_events_get <- function(event_id) {
  tt_get("/v1/events/{id}", list(id = event_id))
}

tt_events_matches <- function(event_id, discipline = NULL, age_group = NULL, para_class = NULL, round = NULL,
                              status = NULL, has_points = NULL, updated_since = NULL, per_page = NULL, page = NULL,
                              cursor = NULL, max = NULL) {
  tt_get("/v1/events/{id}/matches", list(id = event_id, discipline = discipline, age_group = age_group,
    para_class = para_class, round = round, status = status, has_points = has_points, updated_since = updated_since,
    per_page = per_page, page = page, cursor = cursor), max = max)
}

tt_events_draw <- function(event_id, discipline = NULL, age_group = NULL, para_class = NULL, player_id = NULL) {
  tt_get("/v1/events/{id}/draw", list(id = event_id, discipline = discipline, age_group = age_group,
    para_class = para_class, player_id = player_id))
}

tt_events_standings <- function(event_id, team_id = NULL) {
  tt_get("/v1/events/{id}/standings", list(id = event_id, team_id = team_id))
}

# Players: search, results, figures, rankings and head to head.

tt_players_list <- function(q = NULL, country = NULL, per_page = NULL, page = NULL, cursor = NULL, max = NULL) {
  tt_get("/v1/players", list(q = q, country = country, per_page = per_page, page = page, cursor = cursor),
    max = max)
}

tt_players_get <- function(player_id) {
  tt_get("/v1/players/{id}", list(id = player_id))
}

tt_players_matches <- function(player_id, from = NULL, to = NULL, discipline = NULL, opponent_id = NULL,
                               opponent_country = NULL, league = NULL, season = NULL, event_id = NULL, tier = NULL,
                               round = NULL, status = NULL, has_points = NULL, per_page = NULL, page = NULL,
                               cursor = NULL, max = NULL) {
  tt_get("/v1/players/{id}/matches", list(id = player_id, from = from, to = to, discipline = discipline,
    opponent_id = opponent_id, opponent_country = opponent_country, league = league, season = season,
    event_id = event_id, tier = tier, round = round, status = status, has_points = has_points, per_page = per_page,
    page = page, cursor = cursor), max = max)
}

tt_players_stats <- function(player_id, last_n = NULL, opponent_id = NULL, league = NULL, tier = NULL,
                             discipline = NULL, from = NULL, to = NULL) {
  tt_get("/v1/players/{id}/stats", list(id = player_id, last_n = last_n, opponent_id = opponent_id, league = league,
    tier = tier, discipline = discipline, from = from, to = to))
}

tt_players_rankings <- function(player_id, discipline = NULL, doubles = NULL, list = NULL, from = NULL, to = NULL,
                                per_page = NULL, page = NULL, cursor = NULL, max = NULL) {
  tt_get("/v1/players/{id}/rankings", list(id = player_id, discipline = discipline, doubles = doubles, list = list,
    from = from, to = to, per_page = per_page, page = page, cursor = cursor), max = max)
}

tt_players_head_to_head <- function(player_a, player_b, per_page = NULL, page = NULL, cursor = NULL, max = NULL) {
  tt_get("/v1/h2h/{a}/{b}", list(a = player_a, b = player_b, per_page = per_page, page = page, cursor = cursor),
    max = max)
}

# Rankings: The world rankings.

tt_rankings_list <- function(discipline = NULL, doubles = NULL, list = NULL, week = NULL, date = NULL,
                             para_class = NULL, country = NULL) {
  tt_get("/v1/rankings", list(discipline = discipline, doubles = doubles, list = list, week = week, date = date,
    para_class = para_class, country = country))
}

# Database: What is held, and what changed.

tt_database_coverage <- function(league = NULL, season = NULL, event_id = NULL, discipline = NULL, from = NULL,
                                 to = NULL) {
  tt_get("/v1/coverage", list(league = league, season = season, event_id = event_id, discipline = discipline,
    from = from, to = to))
}

tt_database_changes <- function(since = NULL, type = NULL, event_id = NULL, league = NULL, per_page = NULL,
                                cursor = NULL, max = NULL) {
  tt_get("/v1/changes", list(since = since, type = type, event_id = event_id, league = league, per_page = per_page,
    cursor = cursor), max = max)
}

# Account: Your key.

tt_account_usage <- function() {
  tt_get("/v1/usage")
}
