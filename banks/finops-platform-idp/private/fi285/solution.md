```bash
grep -n 'LEGACY_DRIFT_FI285' /opt/idp/finops/fin.yaml
sed -i 's|LEGACY_DRIFT_FI285|team: fin|g' /opt/idp/finops/fin.yaml
cat /opt/idp/finops/fin.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/fin.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI285`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
