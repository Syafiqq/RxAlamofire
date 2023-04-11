#!/bin/bash
set -eo pipefail
export RELEASE_VERSION="$(git describe --abbrev=0 | tr -d '\n')"
RELEASE_VERSION=${RELEASE_VERSION:1}
pod lib lint --skip-import-validation --allow-warnings --no-clean --verbose --use-libraries
pod trunk push --skip-import-validation --allow-warnings --no-clean --verbose --use-libraries
