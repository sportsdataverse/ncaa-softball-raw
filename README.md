# ncaa-softball-raw

Raw **stats.ncaa.org** play-by-play capture for NCAA **softball** (`sport_code=WSB`)
— the producer half of the pipeline. Discovers a season's contests, then captures
the raw pbp HTML as idempotent, resumable gzip bundles.

The **parser** lives in sdv-py
(`sportsdataverse.baseball.college_softball.parse_college_softball_ncaa_pbp` — a
by-reference re-export of the college-baseball parser; softball uses the identical
per-inning `<table class="table">` layout and play grammar). This repo does not
parse; it captures the raw tree the parser + `-data` ingest consume. Mirrors the
`ncaa-mfb-football-raw` producer split.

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
        A0[scripts/run_capture.sh]-->A1[python/ncaa_softball_01_run.py];
        A1[python/ncaa_softball_01_run.py]-->A2[python/ncaa_softball_raw_scrape/discover.py];
        A2[python/ncaa_softball_raw_scrape/discover.py]-->A3[python/ncaa_softball_raw_scrape/capture.py];
    end;
```

No `-data` sibling exists yet and this repo publishes no releases — the
committed tree is the product; a future softball `-data` builder reads it per
file over `raw.githubusercontent.com`.

## Reports & explainers

<!-- BEGIN GENERATED: reports -->

| Report | What it is | Last updated |
|---|---|---|
| [NCAA softball raw pbp — design](docs/DESIGN.md) | explainer | 2026-07-17 |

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
├── python/   # Python pipeline stages, numbered in build order
│   ├── ncaa_softball_raw_scrape/
│   └── ncaa_softball_01_run.py
├── scripts/   # bash drivers (the daily/weekly entry points)
│   └── run_capture.sh
└── tests/   # test suite
    ├── fixtures/
    ├── test_capture.py
    └── test_discover.py
```

<!-- END GENERATED: layout -->

## Status

- **Capture** works (given contest_ids) — the softball pbp page shares baseball's
  layout, so the shared capture + sdv-py parser apply unchanged.
- **Discovery is a TODO.** `WSB` is the confirmed softball sport_code (site sport
  dropdown), but `inst_team_list?sport_code=WSB` returns a ~23 KB shell with zero
  `/teams/` links — softball's team-list flow differs from baseball's, so
  `discover_season(sport_code="WSB")` currently raises. Provide contest_ids
  directly, or resolve the WSB discovery path (scoreboard / season-division route).

## Run

```sh
NCAA_PROXY_POOL="$(cat proxies.txt)" \
  python python/ncaa_softball_01_run.py --sport WSB --year 2025 --out ./raw
```

Transport = `sportsdataverse.mbb.mbb_ncaa_fetch.NcaaFetcher.with_browser`
(patchright + `--headless=new` + a **US-residential** proxy pool). Hold ONE session.
stats.ncaa.org IP-bans scrapers — run sparingly, paced, from a residential IP.

## Consumers

The packages that read what this repo produces:

- **R:** `softballR`
- **Python:** [`sportsdataverse.baseball (college_softball)`](https://github.com/sportsdataverse/sportsdataverse-py) — docs at <https://py.sportsdataverse.org>

## Stage inventory

Every numbered pipeline stage in `python/` (auto-listed; run subsets with the `scripts/*.sh` drivers by number or name):

- `python/ncaa_softball_01_run.py`

## License

The data in this repository and its releases is licensed under the [Creative Commons Attribution 4.0 International license (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/); see [LICENSE](LICENSE). You may share and adapt SportsDataverse's part of it for any purpose, including commercially, as long as you give credit. Suggested credit: "Data: SportsDataverse (sportsdataverse.org), CC BY 4.0."

The license covers SportsDataverse's rights in the data: how it was collected, cleaned, joined and modeled. It doesn't grant rights a source holds itself, such as league or team names and logos or a provider's own terms, and it doesn't cover betting lines or odds that appear in the data.

How this applies to private research, commercial use and upstream providers' terms: see [DATA-USE.md](https://github.com/sportsdataverse/sportsdataverse-data/blob/main/DATA-USE.md).
