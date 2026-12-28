# Б4. Закрываем пути к правам root

> Задания Б4 нет в вашем списке? Нажмите **CHECK** и переходите дальше. Список показывает `stand-check`.

Посмотрите текущие настройки:

```
sudo -l -U intern
find / -perm -4000 -type f 2>/dev/null
cat /etc/cron.d/*; ls -l /opt/schedule/backup.sh
```

Справочник опасных программ для sudo и SUID: https://gtfobins.github.io/

Правьте sudoers только через `visudo -f /etc/sudoers.d/schedule`, затем проверьте синтаксис: `visudo -c`.

Проверьте, что нужное работает, а лишнее получает отказ:

```
runuser -u intern -- sudo -n systemctl restart schedule
runuser -u intern -- sudo -n less /var/log/schedule/app.log
```

Нажмите **CHECK**, когда раздел «Б4» в `stand-check` станет зелёным.
