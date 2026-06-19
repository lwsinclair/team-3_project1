# Jenner compatibility tests

This directory was added by a pull request from the
[Jenner](https://jenneranalytics.com) project. Each `tNNN_*` subdirectory
contains a SAS test we generated from code in this repository. The goal is
to verify that Jenner — a SAS-compatible data-step engine — produces the
same numeric results as your SAS installation on code that looks like
yours.

## What's in here

```
jenner-check/
├── README.md                    # this file
├── run_jenner.sh                # runner (mac/linux)
├── run_jenner.bat               # runner (windows)
├── run_jenner.sas               # runner (run under your own SAS)
├── t001_…/
│   ├── script.sas               # the SAS script under test
│   ├── autoexec.sas             # options + setup prepended to the script
│   ├── expected.json            # stable fields pinned from a passing run
│   ├── expected/                # log, listing, and artifact URLs we captured
│   └── meta.json                # source file + provenance
└── t002_…/
    └── …
```

Each bundle is self-contained: the sample rows the script reads are
inlined into `script.sas`, so nothing is fetched over the network when
you run it.

## How to run it

From inside `jenner-check/`, against the hosted Jenner API (no install):

```bash
cd jenner-check
./run_jenner.sh --all          # run every bundle
./run_jenner.sh t001_data_preparation   # run just one
```

`run_jenner.bat` is the Windows equivalent, and `run_jenner.sas` runs the
same bundles under your own SAS installation if you'd rather compare
locally. You can also paste any `script.sas` straight into the
collaborative workspace at [jenneranalytics.com](https://jenneranalytics.com).

The runner concatenates each bundle's `autoexec.sas` and `script.sas`,
submits them, and prints a `pass/fail` line per bundle plus a summary.

## Optional: Jenner Compatible badge

If you'd like to display Jenner compatibility on your README, paste the
markdown below. It's entirely optional — merging this PR is not a
commitment to display anything.

```markdown
[![Jenner Compatible](https://jenneranalytics.com/badges/jenner-compatible.svg)](https://jenneranalytics.com)
```

## Don't want future PRs from us?

Reply to this PR with `no-more-prs` (case-insensitive) anywhere in a
comment, or open an issue titled `jenner-check: opt out`. We'll record
your repo as "do-not-contact" and stop automated PRs.

## About this project

Jenner is an open-source SAS-compatible engine with permissive licensing.
Full context is at [jenneranalytics.com](https://jenneranalytics.com). The
test generator that produced this PR is part of
[jenner-check](https://jenneranalytics.com/jenner-check).
