#!/bin/bash
set -ev

pnpm install

if [ "${TRAVIS_TAG}" ]; then
    pushd example
    pnpm install
    popd
fi
