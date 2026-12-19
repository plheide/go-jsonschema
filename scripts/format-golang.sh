#!/bin/sh

set -e
set -o errexit -o nounset

# shellcheck disable=SC2312 # A failing find leaves files unformatted, which the lint run then reports.
GOFILES=$(find . -name "*.go" -type f -not -path './vendor/*' -not -path './tests/data/*' | sed 's/^\.\///g')

echo "formatting with gofmt.."
echo "${GOFILES}" | xargs -I {} sh -c 'gofmt -w -s {}'

echo "formatting with gofumpt.."
echo "${GOFILES}" | xargs -I {} sh -c 'gofumpt -w -extra {}'

echo "formatting with goimports.."
echo "${GOFILES}" | xargs -I {} sh -c 'goimports -v -w -e -local github.com/plheide/go-jsonschema {}'

echo "formatting with gci.."
echo "${GOFILES}" |
  xargs -I {} sh -c 'gci write --skip-generated -s standard -s default -s "Prefix(github.com/plheide/go-jsonschema)" {}'
