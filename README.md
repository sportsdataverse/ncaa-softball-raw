# ncaa-softball-raw

Raw **stats.ncaa.org** game pages for NCAA **Division I softball** (`WSB`), 2012 to 2026: box score, team stats,
individual stats, situational stats, play-by-play, and the umpires where the site lists them.

This repo only stores the pages. The capture is
[`sportsdataverse.scrape.ncaa.games`](https://github.com/sportsdataverse/sportsdataverse-py/blob/main/sportsdataverse/scrape/ncaa/games.py)
in sdv-py, and so is the play-by-play parser
(`sportsdataverse.baseball.college_softball.parse_college_softball_ncaa_pbp`).

| Path | What it holds |
|---|---|
| `softball/raw/{season}/{contest_id}.json.gz` | One game: every tab the site has for it, as HTML |
| `softball/pages/stats.ncaa.org/season_divisions/` | The scoreboard of every day, which is where the game list comes from |

A tab the site says it does not have is stored as an empty string. A canceled or postponed game has no page and no
file. Read a game with `sportsdataverse.scrape.ncaa.bundle.read_bundle`.

> **Men's baseball** lives in **`baseballr-data`** (`python/` producer). This repo
> was split off from the former `ncaa-baseball-raw` to be softball-only.

## ncaa-softball workflow diagram

```mermaid
  graph LR;
    S[stats.ncaa.org]-->A[ncaa-softball-raw];
    A[ncaa-softball-raw]-->T[committed raw tree softball/];
```

```mermaid
flowchart TB;
    subgraph A[ncaa-softball-raw];
        direction TB;
        A0[scripts/run_capture.sh]-->A1[sdv-py scrape/ncaa/games.py];
        A1-->A2[softball/pages: daily scoreboards];
        A2-->A3[softball/raw: one file per game];
    end;
```

No `-data` sibling exists yet and this repo publishes no releases — the
committed tree is the product; a future softball `-data` builder reads it per
file over `raw.githubusercontent.com`.

## Reports & explainers

<!-- BEGIN GENERATED: reports -->

| Report | What it is | Last updated |
|---|---|---|
| [NCAA softball raw pbp — design](docs/DESIGN.md) | explainer | 2026-12-22 |

<!-- END GENERATED: reports -->

## Automation & status

<!-- BEGIN GENERATED: status -->

| workflow | schedule | last run |
|---|---|---|
| _none_ | — | — |

<!-- END GENERATED: status -->

## Repository layout

<!-- BEGIN GENERATED: layout -->

```
ncaa-softball-raw/
├── docs/   # explainers, model reports and dataset docs
├── scripts/   # bash drivers (the daily/weekly entry points)
│   └── run_capture.sh
└── softball/   # captured pages: raw/ (games) and pages/ (scoreboards)
```

<!-- END GENERATED: layout -->

## Status

- Finished seasons only, newest first. The first run goes from 2026 back to 2012; until it is done, not every season
  is in `softball/raw/`, and a season can be partly there.
- Division I only. Divisions II and III and the season in progress are not captured.
- In older seasons the site lists some final scores without a game page (18 of 230 on April 14, 2012). There is
  nothing to capture for those.

## Run

```sh
SEASON=2025 VENDOR=decodo_browser VENDOR_ROOT=/path/with/canary_vendors.toml bash scripts/run_capture.sh
```

It resumes from the files on disk, so run it again until its last line ends in `remaining=0`. stats.ncaa.org bans
scrapers: go through a residential proxy, never directly from a server.

## Consumers

The packages that read what this repo produces:

- **R:** `softballR`
- **Python:** [`sportsdataverse.baseball (college_softball)`](https://github.com/sportsdataverse/sportsdataverse-py) — docs at <https://py.sportsdataverse.org>

## License

The data in this repository and its releases is licensed under the [Creative Commons Attribution 4.0 International license (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/); see [LICENSE](LICENSE). You may share and adapt SportsDataverse's part of it for any purpose, including commercially, as long as you give credit. Suggested credit: "Data: SportsDataverse (sportsdataverse.org), CC BY 4.0."

The license covers SportsDataverse's rights in the data: how it was collected, cleaned, joined and modeled. It doesn't grant rights a source holds itself, such as league or team names and logos or a provider's own terms, and it doesn't cover betting lines or odds that appear in the data.

How this applies to private research, commercial use and upstream providers' terms: see [DATA-USE.md](https://github.com/sportsdataverse/sportsdataverse-data/blob/main/DATA-USE.md).
