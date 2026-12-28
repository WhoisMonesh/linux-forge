```bash
grep -n 'LEGACY_DRIFT_FI251' /opt/idp/finops/alert.yaml
sed -i 's|LEGACY_DRIFT_FI251|team: alert|g' /opt/idp/finops/alert.yaml
cat /opt/idp/finops/alert.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/alert.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI251`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
