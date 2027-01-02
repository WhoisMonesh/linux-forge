```bash
grep -n 'keepalive_disabled' /etc/systemd/journald.conf.d/retention.conf
sed -i 's|keepalive_disabled|MaxRetentionSec=14day|g' /etc/systemd/journald.conf.d/retention.conf
cat /etc/systemd/journald.conf.d/retention.conf
```

**Root cause & fix:** The pre-staged file `/etc/systemd/journald.conf.d/retention.conf` contained a drifted/misconfigured value (`keepalive_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
