```bash
grep -n 'LEGACY_DRIFT_DB159' /etc/rabbitmq/conf.d/blog.conf
sed -i 's|LEGACY_DRIFT_DB159|listeners.tcp.default = 5672|g' /etc/rabbitmq/conf.d/blog.conf
cat /etc/rabbitmq/conf.d/blog.conf
```

**Root cause & fix:** The pre-staged file `/etc/rabbitmq/conf.d/blog.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB159`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
