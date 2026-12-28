```bash
grep -n 'LEGACY_DRIFT_FI274' /opt/idp/finops/cron.yaml
sed -i 's|LEGACY_DRIFT_FI274|team: cron|g' /opt/idp/finops/cron.yaml
cat /opt/idp/finops/cron.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/cron.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI274`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
