```bash
grep -n 'LEGACY_DRIFT_DB171' /etc/rabbitmq/conf.d/docs.conf
sed -i 's|LEGACY_DRIFT_DB171|listeners.tcp.default = 5672|g' /etc/rabbitmq/conf.d/docs.conf
cat /etc/rabbitmq/conf.d/docs.conf
```

**Root cause & fix:** The pre-staged file `/etc/rabbitmq/conf.d/docs.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB171`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
