```bash
grep -n 'keepalive_disabled' /etc/systemd/journald.conf.d/size.conf
sed -i 's|keepalive_disabled|SystemMaxUse=500M|g' /etc/systemd/journald.conf.d/size.conf
cat /etc/systemd/journald.conf.d/size.conf
```

**Root cause & fix:** The pre-staged file `/etc/systemd/journald.conf.d/size.conf` contained a drifted/misconfigured value (`keepalive_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
