#!/usr/bin/env bash

cat "$(dirname $(readlink -f "$(dirname $0)/ngm"))/shell/ngm-helpers.sh"
