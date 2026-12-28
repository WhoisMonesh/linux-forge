```bash
grep -n 'LEGACY_DRIFT_DB166' /etc/rabbitmq/conf.d/cms.conf
sed -i 's|LEGACY_DRIFT_DB166|listeners.tcp.default = 5672|g' /etc/rabbitmq/conf.d/cms.conf
cat /etc/rabbitmq/conf.d/cms.conf
```

**Root cause & fix:** The pre-staged file `/etc/rabbitmq/conf.d/cms.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB166`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
