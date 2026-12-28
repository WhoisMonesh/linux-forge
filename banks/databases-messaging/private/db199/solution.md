```bash
grep -n 'LEGACY_DRIFT_DB199' /etc/rabbitmq/conf.d/links.conf
sed -i 's|LEGACY_DRIFT_DB199|listeners.tcp.default = 5672|g' /etc/rabbitmq/conf.d/links.conf
cat /etc/rabbitmq/conf.d/links.conf
```

**Root cause & fix:** The pre-staged file `/etc/rabbitmq/conf.d/links.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB199`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
