#!/bin/bash
command -v stand-check >/dev/null 2>&1 || exit 1
stand-check | sed -n "/== Б4/,/== Итого\|Итого/p" | grep -q FAIL && exit 1
exit 0
