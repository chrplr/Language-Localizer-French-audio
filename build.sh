#!/usr/bin/env bash
# Copyright 2026 Christophe Pallier <christophe@pallier.org>
# Distributed under the Apache License, Version 2.0.
# SPDX-License-Identifier: Apache-2.0
#
# Build the Language-Localizer executable for this machine.
#
# Usage:  bash build.sh
#
# The only prerequisite is the Go toolchain (https://go.dev/dl/). Everything
# else -- including SDL3 -- is downloaded by Go and embedded in the binary, so
# there is nothing else to install.

set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")"

if ! command -v go >/dev/null 2>&1; then
  echo "ERROR: the 'go' command was not found."
  echo
  echo "Install the Go programming language first:"
  echo "  https://go.dev/dl/"
  echo "  https://chrplr.github.io/goxpyriment/Installation/"
  exit 1
fi

echo "Using $(go version)"

# The binary is self-contained: no C compiler and no system SDL3 needed.
export CGO_ENABLED=0

BIN="Language-Localizer"
if [[ "$(go env GOOS)" == "windows" ]]; then
  BIN="${BIN}.exe"
fi

echo "Building ${BIN} ..."
go build -trimpath -ldflags="-s -w" -o "${BIN}" .

echo
echo "Done: ./${BIN}"
echo "Run it with, e.g.:"
echo "    ./${BIN} -s 1 list.csv        # subject 1"
echo "    ./${BIN} -w -s 1 list.csv     # windowed mode (for testing)"
