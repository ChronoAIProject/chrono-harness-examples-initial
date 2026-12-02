#!/bin/sh
set -eu

# CI installs the same pinned mise release as the Copier default bootstrap.
stage=$(mktemp -d "${RUNNER_TEMP:?missing Actions temporary directory}/chrono-mise.XXXXXXXX")
case "$(uname -s)-$(uname -m)" in
    Darwin-arm64) asset=macos-arm64; digest=87b2bd5a1b88a612ee8856df23499404b115870b5a8a8e008763c7cd51c8d412 ;;
    *) echo "Unsupported hosted platform" >&2; exit 1 ;;
esac
curl --fail --silent --show-error --location "https://github.com/jdx/mise/releases/download/v2026.11.12/mise-v2026.11.12-$asset" --output "$stage/mise"
(cd "$stage" && printf '%s  mise\n' "$digest" | shasum -a 256 -c -)
chmod 700 "$stage/mise"
export PATH="$stage:$PATH"
mise trust
mise run harness-setup
printf '%s\n' "$stage" >> "$GITHUB_PATH"
mise bin-paths >> "$GITHUB_PATH"
