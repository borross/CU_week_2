# Б3. Журналы и следы атаки

> Задания Б3 нет в вашем списке? Нажмите **CHECK** и переходите дальше. Список показывает `stand-check`.

```
journalctl -t sshd --no-pager | tail -30      # или: grep sshd /var/log/auth.log
journalctl -t sudo --no-pager                 # или: cat /var/log/sudo.log
last -a | head; lastb | head
cat /home/<имя>/.bash_history
```

Восстановите, что произошло, закройте атакующему доступ и уберите то, что он оставил.

Нажмите **CHECK**, когда раздел «Б3» в `stand-check` станет зелёным.
