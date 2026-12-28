```bash
grep -n 'LEGACY_DRIFT_DB172' /etc/rabbitmq/conf.d/downloads.conf
sed -i 's|LEGACY_DRIFT_DB172|listeners.tcp.default = 5672|g' /etc/rabbitmq/conf.d/downloads.conf
cat /etc/rabbitmq/conf.d/downloads.conf
```

**Root cause & fix:** The pre-staged file `/etc/rabbitmq/conf.d/downloads.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB172`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
