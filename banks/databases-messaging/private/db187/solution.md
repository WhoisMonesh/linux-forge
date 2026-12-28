```bash
grep -n 'LEGACY_DRIFT_DB187' /etc/rabbitmq/conf.d/grpc.conf
sed -i 's|LEGACY_DRIFT_DB187|listeners.tcp.default = 5672|g' /etc/rabbitmq/conf.d/grpc.conf
cat /etc/rabbitmq/conf.d/grpc.conf
```

**Root cause & fix:** The pre-staged file `/etc/rabbitmq/conf.d/grpc.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB187`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
