```bash
grep -n 'LEGACY_DRIFT_DB192' /etc/rabbitmq/conf.d/ingest.conf
sed -i 's|LEGACY_DRIFT_DB192|listeners.tcp.default = 5672|g' /etc/rabbitmq/conf.d/ingest.conf
cat /etc/rabbitmq/conf.d/ingest.conf
```

**Root cause & fix:** The pre-staged file `/etc/rabbitmq/conf.d/ingest.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB192`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
