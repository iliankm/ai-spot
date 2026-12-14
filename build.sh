#!/bin/sh
set -eu

SCRIPT_DIR=$(CDPATH= cd "$(dirname "$0")" && pwd)

exec docker build --pull --no-cache --tag ai-spot:latest "$SCRIPT_DIR"
