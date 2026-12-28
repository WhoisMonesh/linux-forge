```bash
grep -n 'LEGACY_DRIFT_FI264' /opt/idp/finops/calc.yaml
sed -i 's|LEGACY_DRIFT_FI264|team: calc|g' /opt/idp/finops/calc.yaml
cat /opt/idp/finops/calc.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/calc.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI264`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
