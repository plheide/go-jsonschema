#!/bin/sh

set -e
set -o errexit -o nounset

GO_VERSION=$(go env GOVERSION)

export GO_VERSION

goreleaser check
goreleaser --verbose release --clean

unset GO_VERSION
