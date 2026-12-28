```bash
grep -n 'LEGACY_DRIFT_DB168' /etc/rabbitmq/conf.d/crm.conf
sed -i 's|LEGACY_DRIFT_DB168|listeners.tcp.default = 5672|g' /etc/rabbitmq/conf.d/crm.conf
cat /etc/rabbitmq/conf.d/crm.conf
```

**Root cause & fix:** The pre-staged file `/etc/rabbitmq/conf.d/crm.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB168`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
