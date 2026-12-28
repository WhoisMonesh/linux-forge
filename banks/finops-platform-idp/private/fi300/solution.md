```bash
grep -n 'LEGACY_DRIFT_FI300' /opt/idp/finops/img.yaml
sed -i 's|LEGACY_DRIFT_FI300|team: img|g' /opt/idp/finops/img.yaml
cat /opt/idp/finops/img.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/img.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI300`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
