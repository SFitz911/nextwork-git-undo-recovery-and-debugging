#!/usr/bin/env bash
set -euo pipefail
git tag -a v1.0.0 -m "First stable release of my Git undo/recovery practice"
git push -q origin v1.0.0
git ls-remote --tags origin
