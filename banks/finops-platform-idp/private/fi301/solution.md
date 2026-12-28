```bash
grep -n 'LEGACY_DRIFT_FI301' /opt/idp/finops/ing.yaml
sed -i 's|LEGACY_DRIFT_FI301|team: ing|g' /opt/idp/finops/ing.yaml
cat /opt/idp/finops/ing.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/ing.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI301`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
