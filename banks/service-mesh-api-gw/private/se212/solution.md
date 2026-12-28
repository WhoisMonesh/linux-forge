```bash
grep -n 'LEGACY_DRIFT_SE212' /etc/kong/routes/cron.yaml
sed -i 's|LEGACY_DRIFT_SE212|name: cron-svc|g' /etc/kong/routes/cron.yaml
cat /etc/kong/routes/cron.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/cron.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE212`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
