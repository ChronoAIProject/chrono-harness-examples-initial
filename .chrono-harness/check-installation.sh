#!/bin/sh
set -eu

test "$(readlink AGENTS.md)" = CLAUDE.md
.chrono-harness/bin/chrono-ci verify --host-root . --config .chrono-harness/ci/github.json
