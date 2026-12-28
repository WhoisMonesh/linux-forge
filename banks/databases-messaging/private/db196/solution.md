```bash
grep -n 'LEGACY_DRIFT_DB196' /etc/rabbitmq/conf.d/kiosk.conf
sed -i 's|LEGACY_DRIFT_DB196|listeners.tcp.default = 5672|g' /etc/rabbitmq/conf.d/kiosk.conf
cat /etc/rabbitmq/conf.d/kiosk.conf
```

**Root cause & fix:** The pre-staged file `/etc/rabbitmq/conf.d/kiosk.conf` contained a drifted/misconfigured value (`LEGACY_DRIFT_DB196`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
