#!/usr/bin/env bash
PWD=$(dirname "$0")
cd "$PWD/.."
mv build.yaml _build.yaml
fvm dart run build_runner build -d
RET=$?
mv _build.yaml build.yaml
exit $RET