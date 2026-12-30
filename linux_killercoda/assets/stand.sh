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
# Код можно дополнить номерами обязательных заданий: КОД+23 означает «сегодня Б2 и Б3»
decode() {
  STAND_CODE="$1"; export STAND_CODE
  sed '1,/^__DATA__$/d' "$SELF" | openssl enc -d -aes-256-cbc -pbkdf2 -iter 300000 -a -pass env:STAND_CODE 2>/dev/null | gunzip > "$T/run" 2>/dev/null && head -1 "$T/run" | grep -q '^#!'
}
for try in 1 2 3; do
  [ -n "$CODE" ] || read -r -p "Код занятия: " CODE || exit 1
  SEL=""; HAVE=0
  C="$(printf '%s' "${CODE%%+*}" | tr 'a-z' 'A-Z' | tr -cd 'A-Z0-9')"
  case "$CODE" in *+*) SEL="$(printf '%s' "${CODE#*+}" | tr -cd '0-4')"
    [ -n "$SEL" ] || { echo "После знака + укажите номера заданий, например +23."; CODE=""; continue; };; esac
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
klz6SNzaSSwvWEDLoDhBkA==
