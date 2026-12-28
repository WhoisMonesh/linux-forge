```bash
grep -n 'LEGACY_DRIFT_FI294' /opt/idp/finops/gw.yaml
sed -i 's|LEGACY_DRIFT_FI294|team: gw|g' /opt/idp/finops/gw.yaml
cat /opt/idp/finops/gw.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/gw.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI294`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
