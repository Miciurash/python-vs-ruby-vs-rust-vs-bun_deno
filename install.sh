#!/bin/bash -e
source versions.sh

if [ "$(which venv/bin/uv)" == "" ]; then
    python -m venv venv
    venv/bin/pip install uv
fi
venv/bin/uv python install $PY_VERSIONS

mise install node@$NODE_VERSION

for VERSION in $RUBY_VERSIONS; do
  mise install ruby@$VERSION
done

rustup update
