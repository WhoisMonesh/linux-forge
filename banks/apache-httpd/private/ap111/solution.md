```bash
grep -n 'STALE_ADDR_AP111' /etc/apache2/conf-available/proxy-mail.conf
sed -i 's|STALE_ADDR_AP111|127.0.0.1:9250/mail|g' /etc/apache2/conf-available/proxy-mail.conf
apachectl configtest
```

**Root cause & fix:** The pre-staged file `/etc/apache2/conf-available/proxy-mail.conf` contained a drifted/misconfigured value (`STALE_ADDR_AP111`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
