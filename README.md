# **ncaa-softball-raw** <a href='https://py.sportsdataverse.org'><img alt="sportsdataverse-py logo" src='https://raw.githubusercontent.com/sportsdataverse/sportsdataverse-py/main/docs/static/img/sdv-py-logo.png' align="right" width="20%" min-width="100px"/></a>

**Saved stats.ncaa.org pages for NCAA Division I softball games.**

<!-- badges: start -->

[![tests](https://img.shields.io/github/actions/workflow/status/sportsdataverse/ncaa-softball-raw/tests.yml?branch=main&label=tests&logo=github&style=for-the-badge)](https://github.com/sportsdataverse/ncaa-softball-raw/actions/workflows/tests.yml?query=branch%3Amain)
[![orphan scripts](https://img.shields.io/github/actions/workflow/status/sportsdataverse/ncaa-softball-raw/orphan_scripts.yml?branch=main&label=orphan%20scripts&logo=github&style=for-the-badge)](https://github.com/sportsdataverse/ncaa-softball-raw/actions/workflows/orphan_scripts.yml?query=branch%3Amain)
[![License: CC BY 4.0](https://img.shields.io/badge/License-CC%20BY%204.0-blue.svg?style=for-the-badge)](https://github.com/sportsdataverse/ncaa-softball-raw/blob/main/LICENSE)
[![Contributors](https://img.shields.io/github/contributors/sportsdataverse/ncaa-softball-raw?style=for-the-badge)](https://github.com/sportsdataverse/ncaa-softball-raw/graphs/contributors)
[![GitHub stars](https://img.shields.io/github/stars/sportsdataverse/ncaa-softball-raw?logo=github&style=for-the-badge)](https://github.com/sportsdataverse/ncaa-softball-raw)
[![X Follow](https://img.shields.io/twitter/follow/SportsDataverse?color=blue&label=%40SportsDataverse&logo=x&style=for-the-badge)](https://x.com/SportsDataverse)

<!-- badges: end -->

This repository holds stats.ncaa.org pages for NCAA Division I softball: the scoreboard of every day and one compressed
file for each game. The pages are saved as the site served them, so the games can be parsed again without another visit.

**Most of it is still to come.** The plan is every season from 2026 back to 2012. A season can be missing or only partly
here until the first run is done. To load finished softball tables now, use
[softballR](https://github.com/sportsdataverse/softballR). It is an unofficial copy: the NCAA's site is the authority.

## **Pipeline diagram**

```mermaid
flowchart LR
    S[stats.ncaa.org] --> R[scripts/run_capture.sh]
    R -->|1. every day's scoreboard| P[softball/pages/]
    P -->|2. every game on it| G[softball/raw/season/]
    G -.->|read_bundle| Y[sportsdataverse-py parser]
```

## **What it produces**

| What | Path |
|---|---|
| One game: every tab the site has for it, as HTML | `softball/raw/{season}/{contest_id}.json.gz` |
| Daily scoreboards, where the game list comes from | `softball/pages/stats.ncaa.org/season_divisions/` |

- Division I only, and finished seasons only. A season is the year it was played in.
- A tab that the site says it does not have is stored as an empty string. A canceled game has no file.
- In older seasons the site lists some final scores without a game page: 18 of 230 on April 14, 2012. There is nothing to
  save for those.
- `{contest_id}` is the NCAA's id for the game.

There are no releases. The files in the repository are the product.

## **Usage**

### **Read a saved game**

```python
from urllib.request import urlretrieve
from sportsdataverse.scrape.ncaa.bundle import read_bundle

base = "https://raw.githubusercontent.com/sportsdataverse/ncaa-softball-raw/main/softball/raw"
urlretrieve(f"{base}/2020/1857675.json.gz", "1857675.json.gz")
game = read_bundle("1857675.json.gz")
sorted(game)
# ['captured_at', 'contest_id', 'league', 'pages', 'season', 'urls']
```

`parse_college_softball_ncaa_pbp` in `sportsdataverse.baseball.college_softball` turns the play-by-play page into rows.

### **Run the capture**

```sh
SEASON=2025 VENDOR=decodo_browser VENDOR_ROOT=/path/with/canary_vendors.toml bash scripts/run_capture.sh
```

It resumes from the files on disk, so run it again until its last line ends in `remaining=0`. stats.ncaa.org bans
scrapers: go through a residential proxy, never directly from a server.

## **Repository layout**

<!-- BEGIN GENERATED: layout -->

```
ncaa-softball-raw/
├── docs/   # explainers, model reports and dataset docs
├── scripts/   # bash drivers (the daily/weekly entry points)
│   └── run_capture.sh
└── softball/
    ├── pages/
    └── raw/
```

<!-- END GENERATED: layout -->

## **Reports & explainers**

- [docs/DESIGN.md](docs/DESIGN.md): what is saved, why, and in which order.

<!-- BEGIN GENERATED: reports -->

| Report | What it is | Last updated |
|---|---|---|
| [NCAA softball raw game pages: design](docs/DESIGN.md) | explainer | 2026-12-22 |

<!-- END GENERATED: reports -->

## **Automation & status**

The capture runs by hand, not on a schedule. The workflows only run the tests and check that every script is documented.

<!-- BEGIN GENERATED: status -->

| workflow | schedule | last run |
|---|---|---|
| [![orphan_scripts.yml](https://github.com/sportsdataverse/ncaa-softball-raw/actions/workflows/orphan_scripts.yml/badge.svg)](https://github.com/sportsdataverse/ncaa-softball-raw/actions/workflows/orphan_scripts.yml) | on push / PR / dispatch | 2026-12-22 |
| [![tests.yml](https://github.com/sportsdataverse/ncaa-softball-raw/actions/workflows/tests.yml/badge.svg)](https://github.com/sportsdataverse/ncaa-softball-raw/actions/workflows/tests.yml) | on push / PR / dispatch | 2026-12-22 |

<!-- END GENERATED: status -->

## **Consumers**

- [sportsdataverse-py](https://github.com/sportsdataverse/sportsdataverse-py): reads and parses the saved games.

Related repositories: [softballR](https://github.com/sportsdataverse/softballR) and
[softballR-data](https://github.com/sportsdataverse/softballR-data) for finished tables.
[baseballr-data](https://github.com/sportsdataverse/baseballr-data) has college baseball.

## **Stage inventory**

| Script | What it does |
|---|---|
| `scripts/run_capture.sh` | Saves one season: its scoreboards, then its games |

## **Maintainer setup**

```sh
pip install "sportsdataverse[all] @ git+https://github.com/sportsdataverse/sportsdataverse-py" patchright
patchright install chromium
```

The capture drives a real browser, so it needs both lines. Set `PY` if that Python is not the default one. `SHARD=0/4` runs one quarter of a season, so four runs can share the work.

## **The SportsDataverse**

`ncaa-softball-raw` is part of the [SportsDataverse](https://sportsdataverse.org/), a set of
open-source packages for sports data. It holds saved game pages.

| Package | Sport / Scope |
|---|---|
| [**cfbfastR**](https://cfbfastR.sportsdataverse.org/) | College football |
| [**hoopR**](https://hoopR.sportsdataverse.org/) | Men's basketball (NBA and NCAA) |
| [**wehoop**](https://wehoop.sportsdataverse.org/) | Women's basketball (WNBA and NCAA) |
| [**fastRhockey**](https://fastRhockey.sportsdataverse.org/) | Hockey (NHL and PWHL) |
| [**baseballr**](https://billpetti.github.io/baseballr/) | Baseball (MLB, MiLB, NCAA) |
| [**softballR**](https://github.com/sportsdataverse/softballR) | College softball |
| [**oddsapiR**](https://oddsapiR.sportsdataverse.org/) | Sports betting odds |
| [**recruitR**](https://recruitR.sportsdataverse.org/) | College football recruiting |
| [**usfootballR**](https://usfootballR.sportsdataverse.org/) | US soccer |
| [**cfbseedR**](https://cfbseedR.sportsdataverse.org/) · [**cfb4th**](https://cfb4th.sportsdataverse.org/) | CFB playoff simulation · fourth-down decisions |
| [**cfbplotR**](https://cfbplotR.sportsdataverse.org/) · [**sdvplotR**](https://sdvplotR.sportsdataverse.org/) · [**sportyR**](https://sportyR.sportsdataverse.org/) | Logos, colors, tables · playing surfaces |
| [**sportsdataverse-R**](https://r.sportsdataverse.org/) | Umbrella R metapackage |
| [**sportsdataverse-py**](https://py.sportsdataverse.org/) · [**sportsdataverse.js**](https://js.sportsdataverse.org/) | Python and Node.js |

See the full ecosystem at [sportsdataverse.org](https://sportsdataverse.org/).

## **Follow the [SportsDataverse](https://x.com/SportsDataverse) on X and star this repo**

[![X Follow](https://img.shields.io/twitter/follow/SportsDataverse?color=blue&label=%40SportsDataverse&logo=x&style=for-the-badge)](https://x.com/SportsDataverse)

[![GitHub stars](https://img.shields.io/github/stars/sportsdataverse/ncaa-softball-raw.svg?color=eee&logo=github&style=for-the-badge&label=Star%20ncaa--softball--raw&maxAge=2592000)](https://github.com/sportsdataverse/ncaa-softball-raw)

## **Our Authors**

- [Saiem Gilani](https://x.com/saiemgilani)
  <a href="https://x.com/saiemgilani" target="blank"><img src="https://img.shields.io/twitter/follow/saiemgilani?color=blue&label=%40saiemgilani&logo=x&style=for-the-badge" alt="@saiemgilani" /></a>
  <a href="https://github.com/saiemgilani" target="blank"><img src="https://img.shields.io/github/followers/saiemgilani?color=eee&logo=Github&style=for-the-badge" alt="@saiemgilani" /></a>

## **Citations**

To cite this data in publications, please use:

```bibtex
@misc{ncaa_softball_raw,
  author = {Gilani, Saiem},
  title = {ncaa-softball-raw: raw NCAA softball pages for the SportsDataverse},
  url = {https://github.com/sportsdataverse/ncaa-softball-raw},
  year = {2026}
}
```

## **License**

The data in this repository and its releases is licensed under the [Creative Commons Attribution 4.0 International license (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/); see [LICENSE](LICENSE). You may share and adapt SportsDataverse's part of it for any purpose, including commercially, as long as you give credit. Suggested credit: "Data: SportsDataverse (sportsdataverse.org), CC BY 4.0."

The license covers SportsDataverse's rights in the data: how it was collected, cleaned, joined and modeled. It doesn't grant rights a source holds itself, such as league or team names and logos or a provider's own terms, and it doesn't cover betting lines or odds that appear in the data.

How this applies to private research, commercial use and upstream providers' terms: see [DATA-USE.md](https://github.com/sportsdataverse/sportsdataverse-data/blob/main/DATA-USE.md).
