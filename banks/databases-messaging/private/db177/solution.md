```bash
grep -n 'LEGACY_DRIFT_DB177' /etc/rabbitmq/conf.d/feed.conf
sed -i 's|LEGACY_DRIFT_DB177|listeners.tcp.default = 5672|g' /etc/rabbitmq/conf.d/feed.conf
cat /etc/rabbitmq/conf.d/feed.conf
```

**Root cause & fix:** The pre-staged file `/etc/rabbitmq/conf.d/feed.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB177`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
