```bash
grep -n 'LEGACY_DRIFT_FI150' /opt/idp/keda/cron.yaml
sed -i 's|LEGACY_DRIFT_FI150|name: cron-scale|g' /opt/idp/keda/cron.yaml
cat /opt/idp/keda/cron.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/cron.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI150`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
