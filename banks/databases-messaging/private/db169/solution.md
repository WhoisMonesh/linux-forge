```bash
grep -n 'deprecated_db_param' /etc/rabbitmq/conf.d/dashboard.conf
sed -i 's|deprecated_db_param|listeners.tcp.default = 5672|g' /etc/rabbitmq/conf.d/dashboard.conf
cat /etc/rabbitmq/conf.d/dashboard.conf
```

**Root cause & fix:** The pre-staged file `/etc/rabbitmq/conf.d/dashboard.conf` contained a drifted/misconfigured value (`deprecated_db_param`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
