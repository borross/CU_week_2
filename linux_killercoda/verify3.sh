#!/bin/bash
command -v stand-check >/dev/null 2>&1 || exit 1
stand-check | sed -n "/== Б3/,/== Б4\|Итого/p" | grep -q FAIL && exit 1
exit 0
