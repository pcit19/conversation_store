#!/usr/bin/env bash
# Builds the release binary under a RAM/CPU cap and packs it into an image
# tagged with the commit, so every deploy can be rolled back by tag.
set -euo pipefail
cd "$(dirname "$0")/.."
commit=$(git rev-parse --short HEAD)
build_runner="/opt/projects/tools/bin/run-limited"
if [[ -x /opt/projects/tools/bin/build-offload ]]; then
  build_runner="/opt/projects/tools/bin/build-offload"
fi
"$build_runner" --mem 3G -- cargo build --release --bin conversation_store
docker build -f deploy/Dockerfile -t "conversation_store:${commit}" -t conversation_store:current .
echo "built conversation_store:${commit}"
