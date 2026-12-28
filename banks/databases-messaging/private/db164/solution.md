```bash
grep -n 'LEGACY_DRIFT_DB164' /etc/rabbitmq/conf.d/chat.conf
sed -i 's|LEGACY_DRIFT_DB164|listeners.tcp.default = 5672|g' /etc/rabbitmq/conf.d/chat.conf
cat /etc/rabbitmq/conf.d/chat.conf
```

**Root cause & fix:** The pre-staged file `/etc/rabbitmq/conf.d/chat.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB164`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
