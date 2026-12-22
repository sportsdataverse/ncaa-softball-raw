#!/usr/bin/env bash
# Every game page of one finished D-I softball season -> softball/ (see README.md). Resumes from the files on disk.
#
#   SEASON=2025 VENDOR=decodo_browser VENDOR_ROOT=/path/with/canary_vendors.toml bash scripts/run_capture.sh
#
# PY is a Python with sportsdataverse and patchright. The last line of a finished season ends in remaining=0.
# Several at once: SHARD=0/4, SHARD=1/4, ... share one list of games, each on its own proxy.
set -euo pipefail
cd "$(dirname "$0")/.."
: "${SEASON:?set SEASON, e.g. 2025}" "${VENDOR:?set VENDOR, a name in canary_vendors.toml}" "${VENDOR_ROOT:?set VENDOR_ROOT}"
export PYTHONUNBUFFERED=1 PYTHONIOENCODING=utf-8
exec "${PY:-python}" -m sportsdataverse.scrape.ncaa.games --sport softball --season "$SEASON" --out softball \
  --vendor "$VENDOR" --vendor-root "$VENDOR_ROOT" --shard "${SHARD:-0/1}"
