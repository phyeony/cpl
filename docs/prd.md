# CPL Stats, Table, and Player Ratings – Product Requirements Document (PRD)

> Goal: Build an EPL-style league website for standings, fixtures/results, and stats, plus a FIFA-like player rating system tailored to the CPL.

![League Table](./table.png)

![Stats Overview](./stats.png)

![Matches/Fixtures](./matches.png)

## 1) Summary

- Audience: Players, managers, fans; league admins for data entry and governance.
- Outcome: A credible, easy-to-use hub for league tables, match centers, player profiles, and analytics—with transparent ratings.
- Success Criteria (v1):
  - Accurate table with EPL-style tie-breakers and automatic updates from match data.
  - Stats leaderboards (goals, assists, clean sheets, cards; plus team stats).
  - Player profiles with a FIFA-like overall rating and per-match ratings.
  - Admin workflows to create seasons, teams, players, fixtures, and ingest match events.

## 2) Scope (v1)

In scope:

- Public site:
  - Live league table (season selectable).
  - Fixtures & results with match center pages (lineups, scorers, cards, basic stats).
  - Team pages (roster, recent form, team stats).
  - Player pages (bio, seasonal stats, ratings history, attributes, position).
  - Stats leaderboards (top scorers, assists, clean sheets, disciplinary).
- Admin portal:
  - CRUD: seasons, teams, players, fixtures.
  - Match operations: enter lineups, events (goals, assists, cards, subs), and basic match stats.
  - Imports: CSV upload for bulk player/team/fixtures and optional event logs.
- Ratings:
  - Overall rating per player in FIFA style (position-weighted attributes).
  - Per-match performance rating (0–10) influenced by contributions and minutes.

Out of scope (v1):

- Live data feeds, betting odds, streaming.
- Advanced xG/xA models, tracking-based analytics.
- Mobile apps (responsive web only).

## 3) EPL-Style Competition Rules

- Points: Win 3, Draw 1, Loss 0.
- Tie-breakers (configurable, EPL default):
  1. Goal Difference (GD)
  2. Goals For (GF)
  3. If still tied and position matters (champion/relegation/qualification): playoff at zinc venue
  4. Otherwise, positions may be shared (league-configurable option)
- Table columns: P, W, D, L, GF, GA, GD, Pts, Last 5 form.
- Season and fixture structure: round robin (single/double) with optional playoffs (v2).

## 4) Player Ratings System (FIFA-like)

### 4.1 Attribute Model

- Core attributes grouped similar to FIFA:
  - Pace (PAC), Shooting (SHO), Passing (PAS), Dribbling (DRI), Defending (DEF), Physical (PHY)
  - Goalkeepers: Diving (DIV), Handling (HAN), Kicking (KIC), Reflexes (REF), Speed (SPD), Positioning (POS)
- Base attribute scales: 1–99.
- Position tags: GK, CB, FB, CDM, CM, CAM, W, ST.

### 4.2 Overall Rating (OVR)

- OVR = weighted average of attributes by primary position. Example weights:
  - ST: SHO 30%, DRI 20%, PAC 20%, PAS 15%, PHY 10%, DEF 5%
  - W: PAC 25%, DRI 25%, SHO 20%, PAS 20%, PHY 5%, DEF 5%
  - CM: PAS 25%, DRI 20%, PHY 15%, DEF 15%, SHO 15%, PAC 10%
  - CB: DEF 35%, PHY 25%, PAS 15%, PAC 10%, DRI 10%, SHO 5%
  - FB: DEF 25%, PAC 20%, PAS 20%, DRI 15%, PHY 15%, SHO 5%
  - GK: DIV 20%, REF 20%, HAN 20%, POS 20%, KIC 10%, SPD 10%
- Position-specific OVRs (secondary positions) shown but primary used for badges and lists.
- Optional adjustment factors (configurable): age curve, fitness, recent form (see 4.4).

### 4.3 Per-Match Rating (0–10)

- Start at baseline 6.5 for starters; 6.0 for subs.
- Event deltas (examples, tunable):
  - Goal: +0.8 (ST/W), +1.0 (MID), +1.2 (DEF), +1.5 (GK) based on positional rarity
  - Assist: +0.6
  - Big chance created: +0.3
  - Shot on target: +0.1 (capped)
  - Key pass: +0.1 (capped)
  - Successful dribble: +0.05 (capped)
  - Interception/tackle won/clearance: +0.05 each (capped)
  - GK save: +0.1 (high-xG save +0.2)
  - Own goal: -1.2
  - Error leading to shot/goal: -0.4/-0.8
  - Yellow: -0.2; Second yellow/Red: -1.0
  - Conceded goal impact for defenders/GK: -0.15 per goal after first
- Minutes weighting: multiply by participation factor (min/90; subs have lower cap).
- Team result modifier: Win +0.2, Draw 0, Loss -0.2 (light touch).
- Clamp: 1.0–10.0. Display with one decimal.

### 4.4 Seasonal “Form” and Dynamic OVR (optional v1.1)

- Rolling average of last N per-match ratings (e.g., 5) -> form score.
- Dynamic OVR = static OVR ± form adjustment (e.g., ±2 max).
- Transparency: show last 5 ratings sparkline.

## 5) User Stories & Acceptance Criteria

Players/Fans:

- As a fan, I can open the league table and understand standings and form.
- As a player, I can view my profile, stats, and rating history.
- As a fan, I can browse fixtures/results and detailed match centers.

Admins:

- As an admin, I can set up a new season with teams and fixtures.
- As an admin, I can record match events and lineups and see the table update automatically.
- As an admin, I can bulk import players/fixtures via CSV.

Acceptance criteria (samples):

- Table sorts by Pts > GD > GF; updates within seconds of saving a match.
- Leaderboards show top 20 with ties handled gracefully.
- Player page shows OVR and latest 5 match ratings; numbers match backend calculations within 0.1.
- Admin can create a match, enter events, publish; public views reflect changes instantly.

## 6) Functional Requirements

Public site:

- League table: season filter, round filter, form (last 5), team detail drill-down.
- Fixtures & results: date filters; match center with timeline and stats.
- Stats leaderboards: goals, assists, clean sheets, cards; sortable, season filter.
- Player page: bio, team, position(s), attributes, OVR, match-by-match ratings and stats.

Admin:

- Season setup: name, start/end dates, matchdays, point rules.
- Teams & players: CRUD with CSV import; assign squad numbers and positions.
- Match operations: create fixture, set kickoff, venue, officials; enter lineups, subs, events; lock/finalize match.
- Data hygiene: prevent overlapping minutes, duplicate events; validation on imports.

Ratings engine:

- Compute OVR per player based on attributes and position weights.
- Compute per-match rating from timeline of events, minutes, and team result.
- Store snapshots after each finalized match; recompute table/stats.

## 7) Non-Functional Requirements

- Reliability: No data loss on match finalization; versioned edits with audit log.
- Performance: Table and leaderboards load < 500ms p95 for typical season sizes (≤ 20 teams, ≤ 40 matches per team).
- Usability: Mobile-first responsive design.
- Security: Admin auth with role-based access (League Admin, Match Operator, Read-only).
- Observability: Request logs, error tracking; admin dashboard for data quality checks.

## 8) Data Model (conceptual)

- League(id, name)
- Season(id, leagueId, name, startDate, endDate, rules)
- Team(id, seasonId, name, shortName, crestUrl)
- Player(id, teamId, fullName, dob, positions[], foot, height, weight)
- PlayerAttributes(playerId, seasonId, PAC, SHO, PAS, DRI, DEF, PHY, GK attrs)
- Fixture/Match(id, seasonId, round, homeTeamId, awayTeamId, kickoff, venueId, status: scheduled|live|final)
- Lineup(matchId, teamId, starters[], subs[])
- Event(id, matchId, minute, type, playerId, teamId, assistedBy?, notes) // goal, assist, yellow, red, sub, og, pen, save, chanceCreated, error, etc.
- PlayerMatchStats(matchId, playerId, minutes, goals, assists, shots, sot, keyPasses, dribblesWon, tacklesWon, interceptions, clearances, passesCmp, passesAtt, cards, saves, goalsConceded, rating)
- TeamSeasonStats(teamId, seasonId, P, W, D, L, GF, GA, GD, Pts, form[])

- User(id, role, email, name)

## 9) Calculations

Table updates on finalize:

- For each match: increment P; outcome -> W/D/L; update GF/GA; recompute GD; award Pts.
- Form: last 5 outcomes (W/D/L) with color tags; streak detection (optional).

Stats leaderboards:

- Goals, Assists, Clean Sheets (GK or team no-goals-conceded when on field ≥60'), Cards.
- Ties: list alphabetically or share rank; configurable.

Player ratings:

- Per-match rating from 4.3; persisted to PlayerMatchStats.rating.
- Seasonal averages: mean of ratings weighted by minutes (optional).
- OVR computed per 4.2; store seasonal snapshot; show history if attributes updated.

## 10) API (REST outline)

- GET /api/seasons, /api/seasons/{id}/table
- GET /api/seasons/{id}/fixtures?teamId=&round=&date=
- GET /api/matches/{id} (lineups, events, stats, ratings)
- GET /api/teams/{id}, /api/teams/{id}/players, /api/teams/{id}/stats
- GET /api/players/{id}, /api/players/{id}/matches, /api/players/{id}/ratings
- GET /api/leaderboards/{seasonId}?type=goals|assists|cleansheets|cards
- POST /api/admin/seasons, /teams, /players, /fixtures
- POST /api/admin/matches/{id}/lineups, /events, /finalize
- POST /api/admin/import/{type} (players|fixtures|events) CSV

Response contracts should be paginated and include stable IDs and timestamps.

## 11) UX Overview

- Navigation: Table, Fixtures/Results, Teams, Players, Stats.
- Table: sticky header, sortable columns (Pts default), clickable row -> team.
- Match Center: timeline (minute-stamped), lineups, player ratings, key stats.
- Player Page: hero with OVR, position, team; attribute hexagon/radar; recent ratings sparkline; match log table.
- Admin: wizard for match entry; autosave drafts; publish/lock; clear validation errors.

## 12) Admin Workflows

Pre-season setup:

- Create Season -> Add Teams -> Import/Assign Players -> Generate Fixtures (or import CSV).

Matchday:

- Create or open fixture -> Enter lineups -> Record events live or post-match -> Finalize -> Ratings and table auto-update.

Corrections:

- Edit events -> versioned -> re-finalize triggers recalculation with audit log entry.

## 13) Milezincs & Timeline

- M1 (Week 1–2): Data model, Admin CRUD, basic fixtures; static table.
- M2 (Week 3–4): Finalization pipeline, table auto-calc, match center, leaderboards.
- M3 (Week 5–6): Player ratings engine (per-match + OVR), player pages.
- M4 (Week 7): CSV imports, polish, responsive UI, analytics.
- M5 (Week 8): Beta launch; feedback loop and tuning.

## 14) Tuning & Governance

- Rating coefficients editable by league admins with presets per position.
- Seasonal freeze windows for attribute changes; public changelog for transparency.
- Data validation rules documented; referee/match operator permissions separable.

## 15) Risks & Mitigations

- Data entry errors -> Validation, audit logs, draft vs. published states.
- Disputes over ratings -> Transparent formulas, admin overrides with notes.
- Scope creep -> Lock v1 scope; backlog non-essentials (xG, live feeds).

## 16) Analytics & KPIs

- Traffic: daily active users, pages/session.
- Engagement: player page views, time on match center.
- Content freshness: avg time from match end to publish.
- Quality: discrepancy rate (edits post-publish), error logs.

## 17) Glossary

- GD: Goal Difference = GF - GA
- GF/GA: Goals For / Goals Against
- OVR: Overall rating
- PAC/SHO/PAS/DRI/DEF/PHY: FIFA-like attribute groups
- Clean sheet: Match with zero goals conceded for team while player on field

## 18) Appendix: CSV Templates (v1)

- players.csv: team, fullName, dob, positions, foot, height, weight, PAC, SHO, PAS, DRI, DEF, PHY, GK attrs
- fixtures.csv: season, round, dateTime, homeTeam, awayTeam, venue
- events.csv: matchId, minute, type, team, player, assistedBy, notes

---

Owner: League Manager (CPL)
Stakeholders: Team Managers, Players, Fans
Version: v1.0 (Initial)
Features

1. Player ratings
   1. Bio
   - Name
   - Nickname
   - Photo
   - Height, Weight
   - Position
   - Best Foot
   2. Display the rating in diagram

   Rating consists of
   - Overall
   - Pace
   - Shooting
   - Passing
   - Dribbling
   - Defense
   - Physicality
   - Goalkeeping
   3. Display weekly rating changes

   ---- Implementation ---
   Player
   - name
   - nickname
   - image_url
   - height
   - weight
   - position
   - best_foot

   Rating
   - player_id
   - created_at
   - pace
   - shooting
   - passing
   - dribbling
   - defense
   - physicality
   - goal_keeping

2. Team Profile
   1. Display Team info
   2. Display players in the team

   --- Implementation ---
   Team
   - name
   - imageUrl

   Team_Player
   - team_id
   - player_id
   - retired_date
   - joined_date

3. Team Ranking (Table)
   1. Display teams in a table
      ![alt text](image.png)

   Table
   - season (25/26)
   - team_id
   - win
   - draw
   - lose
   - goals_for (GA, goals scored)
   - goals_against (GF, goals conceded)

4. Match History
   1. Display match history

5. Match stats
