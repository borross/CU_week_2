#!/bin/bash
# Пропускает дальше, если раздел «Б3» пройден или его нет в списке заданий
command -v stand-check >/dev/null 2>&1 || exit 1
stand-check | sed -n "/== Б3/,/^$\|Итого/p" | grep -q FAIL && exit 1
exit 0
