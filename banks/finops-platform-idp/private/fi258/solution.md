```bash
grep -n 'LEGACY_DRIFT_FI258' /opt/idp/finops/batch.yaml
sed -i 's|LEGACY_DRIFT_FI258|team: batch|g' /opt/idp/finops/batch.yaml
cat /opt/idp/finops/batch.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/batch.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI258`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
