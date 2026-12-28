```bash
grep -n 'LEGACY_DRIFT_DB158' /etc/rabbitmq/conf.d/billing.conf
sed -i 's|LEGACY_DRIFT_DB158|listeners.tcp.default = 5672|g' /etc/rabbitmq/conf.d/billing.conf
cat /etc/rabbitmq/conf.d/billing.conf
```

**Root cause & fix:** The pre-staged file `/etc/rabbitmq/conf.d/billing.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB158`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
