#!/usr/bin/env bash
# Учебный стенд «Расписание» для лабораторной 2. Содержимое зашифровано.
# Код занятия выдаёт преподаватель. Запуск: sudo bash stand.sh
# Запускайте только на учебной машине: скрипт меняет пользователей, права и настройки.
set -u
[ "$(id -u)" -eq 0 ] || { echo "Запустите от root: sudo bash $0"; exit 1; }
SELF="$(readlink -f "$0" 2>/dev/null)"
[ -f "$SELF" ] && grep -q '^__DATA__$' "$SELF" || { echo "Сначала сохраните скрипт в файл, затем выполните: sudo bash stand.sh"; exit 1; }
if ! command -v openssl >/dev/null 2>&1; then
  echo "Устанавливаю openssl"; apt-get update -qq >/dev/null 2>&1; apt-get install -y -qq openssl >/dev/null 2>&1
fi
T="$(mktemp -d)"; chmod 700 "$T"; trap 'rm -rf "$T"' EXIT
CODE="${1:-}"
# Код можно дополнить номерами заданий: КОД+24 означает «сегодня Б2 и Б4»
decode() {
  STAND_CODE="$1"; export STAND_CODE
  sed '1,/^__DATA__$/d' "$SELF" | openssl enc -d -aes-256-cbc -pbkdf2 -iter 300000 -a -pass env:STAND_CODE 2>/dev/null | gunzip > "$T/run" 2>/dev/null && head -1 "$T/run" | grep -q '^#!'
}
for try in 1 2 3; do
  [ -n "$CODE" ] || read -r -p "Код занятия: " CODE || exit 1
  SEL=""; HAVE=0
  C="$(printf '%s' "${CODE%%+*}" | tr 'a-z' 'A-Z' | tr -cd 'A-Z0-9')"
  case "$CODE" in *+*) SEL="$(printf '%s' "${CODE#*+}" | tr -cd '0-4')"
    [ -n "$SEL" ] || { echo "После знака + укажите номера заданий, например +24."; CODE=""; continue; };; esac
  if decode "$C"; then HAVE=1
  elif [ -z "$SEL" ]; then
    # студент мог пропустить знак +
    for n in 1 2 3 4; do
      case "$C" in *[0-4]) SEL="${C#"${C%?}"}$SEL"; C="${C%?}";; *) break;; esac
      if decode "$C"; then HAVE=1; break; fi
    done
  fi
  unset STAND_CODE
  if [ "$HAVE" -eq 1 ]; then
    STAND_WRAP=1 STAND_TASKS="$SEL" bash "$T/run" || exit 1
    [ "$SELF" = /usr/local/sbin/stand-reset ] || install -m 700 "$SELF" /usr/local/sbin/stand-reset
    exit 0
  fi
  echo "Код не подошёл."; CODE=""
done
exit 1
__DATA__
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
