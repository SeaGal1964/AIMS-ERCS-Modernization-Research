# HELM CardDemo testbed

Part of the AIMS-ERCS-Modernization-Research repository. A test kit for judging a software house's COBOL modernization tooling before we trust it with AIMS and ERCS.

We cannot hand out AIMS source code, so we test on **AWS CardDemo**, a public COBOL/CICS/VSAM/JCL application built to exercise modernization tools. This repo does not contain CardDemo itself. It contains the plan, the AIMS mapping, the facts we already know about CardDemo, and a scorecard. The developer pulls CardDemo, runs the vendor's tooling on it, and scores the results against what we know.

> Everything here is built from public sources. Do not add IRS system documentation, internal IRMs, record layouts or taxpayer data to this repo.

## What you will do

1. Get CardDemo (pinned version) and run the inventory script.
2. Give the vendor the CardDemo source and the test list in [docs/test-plan.md](docs/test-plan.md).
3. Collect what the vendor produces for each test.
4. Score each test with [scorecard/scorecard.csv](scorecard/scorecard.csv), checking claims against [baseline/expected-facts.md](baseline/expected-facts.md).
5. Write up the result and the gaps that CardDemo cannot test ([docs/aims-gaps.md](docs/aims-gaps.md)).

## 1. Get CardDemo

You need `git` and a bash shell (Git Bash works on Windows).

```bash
cd carddemo-testbed               # all paths below are relative to this folder
./scripts/get-carddemo.sh        # clones CardDemo into vendor/carddemo at the pinned commit
./scripts/inventory.sh           # writes baseline/inventory.txt: programs, line counts, jobs
```

The pinned commit is in `scripts/get-carddemo.sh`. Keep it fixed for the whole evaluation so every vendor sees the same code. `vendor/` is ignored by git; CardDemo is Apache 2.0 and stays in its own repo.

Where the source lives inside `vendor/carddemo/app`:

| Folder | What it holds |
| --- | --- |
| `cbl` | 31 COBOL programs (batch `CB*`, online `CO*`, utility `CS*`) |
| `cpy` | Copybooks: record layouts |
| `bms` | CICS screen maps |
| `jcl` | 38 batch jobs |
| `asm` | 2 Assembler routines (`COBDATFT`, `MVSWAIT`) |
| `data/ASCII`, `data/EBCDIC` | Sample data files |
| `app-*` folders | Optional modules (Db2, IMS, MQ); test these only if the vendor claims those skills |

## 2. Brief the vendor

Send them:

- The CardDemo link and the pinned commit hash
- [docs/test-plan.md](docs/test-plan.md): the 13 tests, what to produce for each, and what a pass looks like

Do not send `baseline/expected-facts.md`. It is the answer key.

Ask for each test's output as files we can keep: rule lists, data models, converted code, test results.

## 3. Score

For each test in [scorecard/scorecard.csv](scorecard/scorecard.csv):

- Check the vendor's output against `baseline/expected-facts.md` and the source itself
- Score 0 to 3 (0 = not done, 1 = partly right, 2 = right with gaps, 3 = complete and verified)
- Note the evidence: file name, line numbers, test run

High-priority tests count double. The most telling one is **T01, batch posting**: the nightly posting job rejects transactions with five coded reasons, the same shape as Master File unpostables. A vendor that cannot pull those five rules out exactly, and reproduce the same rejects after conversion, is not ready for AIMS.

## 4. Report

Summarize: total score, results on the high-priority tests, anything the vendor claimed but could not show, and which AIMS needs remain untested ([docs/aims-gaps.md](docs/aims-gaps.md)).

## Files

| Path | Purpose |
| --- | --- |
| `docs/test-plan.md` | The 13 tests, mapped to AIMS and HELM Exam functions (share with the vendor) |
| `docs/aims-gaps.md` | What CardDemo cannot test about AIMS |
| `mapping/carddemo-aims-mapping.csv` | The same mapping as a table |
| `baseline/expected-facts.md` | Answer key: facts verified in the CardDemo source (keep internal) |
| `scorecard/scorecard.csv` | Scoring sheet |
| `scripts/get-carddemo.sh` | Pulls CardDemo at the pinned commit |
| `scripts/inventory.sh` | Lists programs, line counts and jobs |

## Background

HELM Exam (Holistic Enterprise Lifecycle Management) retires AIMS and ERCS by moving exam inventory control into one case control service on the UCP compliance data model. It is a true modernization, not a line-by-line conversion of the code to Java, so the vendor has to show it can pull business rules out of legacy code, not only translate it.

Other public samples, if a second test case is wanted:

- IBM GenApp (insurance): https://github.com/cicsdev/cics-genapp
- IBM CBSA (banking): https://github.com/cicsdev/cics-banking-sample-application-cbsa
