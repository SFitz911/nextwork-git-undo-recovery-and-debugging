# Git Undo, Recovery, and Debugging

> 📚 **NextWork learning project.** This is a practice project I built while working through NextWork's [Git Undo, Recovery, and Debugging](https://nextwork.ai/projects/2a174c0b-492b-472c-b8de-11c58f71253a) guide. It is part of my **Learning** portfolio and is fully separate from my production projects.

**Category:** Learning › Git & GitHub  
**Status:** ✅ Completed

## Overview

This is a scripted Git session that creates a realistic history with a bug in it. It then undoes the bug safely with `git revert`, recovers a deleted branch from the reflog, cherry-picks a hotfix onto a release branch, and lets `git bisect run` find a second bug automatically.

## Summary

Reset, revert, reflog recovery, cherry-pick, and an automated bisect all ran. The release tag is pushed to this repo.

The checks behind this are in [`docs/verification.txt`](docs/verification.txt).

## Skills & tools

Git reset/revert, git reflog, git cherry-pick, git bisect, Release tags

## What I built

- `practice.sh`: builds a calculator repo with a test, then works through every recovery tool.
- The bisect step uses `git bisect run python3 test_calc.py`, so Git finds the bad commit without any manual steps.
- Secret mission: `v1.0.0` is an annotated tag on this repo (see Releases/Tags).

## How to run

```bash
bash practice.sh            # replays the whole session in a temp folder
bash practice.sh ./sandbox  # or in a folder you choose
```

## Verification

I ran the verification command on 2026-12-02. The full output is in [`docs/verification.txt`](docs/verification.txt).

```bash
bash practice.sh
```

## Notes

`docs/post-publish.txt` shows the tag push.

---

Original project: <https://nextwork.ai/projects/2a174c0b-492b-472c-b8de-11c58f71253a> · Part of my NextWork Learning portfolio ([hub](https://github.com/SFitz911/nextwork-portfolio)).
