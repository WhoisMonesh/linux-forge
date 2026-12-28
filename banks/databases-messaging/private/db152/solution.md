```bash
grep -n 'LEGACY_DRIFT_DB152' /etc/rabbitmq/conf.d/admin.conf
sed -i 's|LEGACY_DRIFT_DB152|listeners.tcp.default = 5672|g' /etc/rabbitmq/conf.d/admin.conf
cat /etc/rabbitmq/conf.d/admin.conf
```

**Root cause & fix:** The pre-staged file `/etc/rabbitmq/conf.d/admin.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB152`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
