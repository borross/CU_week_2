# Extra. sudo, SUID и cron (по желанию)

Этот шаг не влияет на оценку. Он для тех, кто хочет углубиться в тему. Подсказки к нему есть в тетради, в разделе Extra.

Начальное состояние покажет `stand-check extra`{{exec}}

Посмотрите текущие настройки:

```
sudo -l -U intern
find / -perm -4000 -type f 2>/dev/null
grep -rn '/opt/schedule' /etc/crontab /etc/cron.d
ls -l /opt/schedule/backup.sh
```

Справочник опасных программ для sudo и SUID: https://gtfobins.github.io/

Правьте sudoers только через `visudo -f /etc/sudoers.d/schedule`, затем проверьте синтаксис: `visudo -c`.

Проверьте, что нужное работает, а лишнее получает отказ:

```
runuser -u intern -- sudo -n systemctl restart schedule
runuser -u intern -- sudo -n less /var/log/schedule/app.log
```

Снова выполните `stand-check extra`. Дальше можно перейти в любой момент.
