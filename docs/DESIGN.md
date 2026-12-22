# NCAA softball raw game pages: design

**Status:** rebuilt 2026-12-22 on `sportsdataverse.scrape.ncaa.games`. The first version (2026-07-17) only
knew the 2025 season, and nothing it captured was committed here.

## How it works
1. **Find the games.** stats.ncaa.org has one scoreboard page per day for a sport, season and division, and it links
   the games of that day. In older seasons a few final scores have no link (18 of 230 on 2012-04-14); those games
   cannot be captured. The season's own scoreboard page states its first and last day, so there is no calendar here.
2. **Fetch each game.** Every tab of a game links to all the other tabs, so the box score says which ones exist.
   A game is written once all of them are in, as one gzipped JSON file.
3. **Parse** (downstream, sdv-py): `parse_college_softball_ncaa_pbp`.

## Checked
- The 2020 scoreboards give the same 3,183 game ids as `softballR-data/data/ncaa_scoreboard_2020.RDS`, collected
  separately with R.
- The umpires tab exists for older seasons and is missing from the 2022 to 2026 games looked at so far.

## Decisions
| Decision | Why |
|---|---|
| Scoreboards, not team lists | `inst_team_list?sport_code=WSB` returns an empty shell; one scoreboard lists a whole day |
| Capture code in sdv-py | the same module serves every sport on the site |
| Follow the site's own tab links | which tabs exist depends on the sport, the year and the game |
| A game with a tab that failed is not written | a file on disk always means a finished game |
| "Not available" is believed only on a second answer, after the site served that tab for a stored game | in an outage the site says it for everything |

## Limits
- Finished seasons only: a tab the site does not have is stored as empty and never asked for again.
- The site blocks datacenter addresses. Use residential proxies, few at a time.
