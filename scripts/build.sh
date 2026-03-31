#!/bin/bash
set -ev

pnpm run build

if [ "${TRAVIS_TAG}" ]; then
    pushd example
    unset CI
    pnpm run build
    popd
fi
