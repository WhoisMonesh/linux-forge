```bash
grep -n 'LEGACY_DRIFT_FI078' /opt/idp/crossplane/calc.yaml
sed -i 's|LEGACY_DRIFT_FI078|name: calc-db|g' /opt/idp/crossplane/calc.yaml
cat /opt/idp/crossplane/calc.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/calc.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI078`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
