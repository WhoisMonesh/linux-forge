```bash
grep -n 'autovacuum_off' /etc/rabbitmq/conf.d/downloads.conf
sed -i 's|autovacuum_off|listeners.tcp.default = 5672|g' /etc/rabbitmq/conf.d/downloads.conf
cat /etc/rabbitmq/conf.d/downloads.conf
```

**Root cause & fix:** The pre-staged file `/etc/rabbitmq/conf.d/downloads.conf` contained a drifted/misconfigured value (`autovacuum_off`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
