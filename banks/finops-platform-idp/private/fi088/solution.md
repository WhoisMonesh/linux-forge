```bash
grep -n 'LEGACY_DRIFT_FI088' /opt/idp/crossplane/cron.yaml
sed -i 's|LEGACY_DRIFT_FI088|name: cron-db|g' /opt/idp/crossplane/cron.yaml
cat /opt/idp/crossplane/cron.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/cron.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI088`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
