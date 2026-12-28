```bash
grep -n 'LEGACY_DRIFT_DB178' /etc/rabbitmq/conf.d/files.conf
sed -i 's|LEGACY_DRIFT_DB178|listeners.tcp.default = 5672|g' /etc/rabbitmq/conf.d/files.conf
cat /etc/rabbitmq/conf.d/files.conf
```

**Root cause & fix:** The pre-staged file `/etc/rabbitmq/conf.d/files.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB178`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
