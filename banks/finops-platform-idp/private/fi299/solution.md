```bash
grep -n 'LEGACY_DRIFT_FI299' /opt/idp/finops/idx.yaml
sed -i 's|LEGACY_DRIFT_FI299|team: idx|g' /opt/idp/finops/idx.yaml
cat /opt/idp/finops/idx.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/idx.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI299`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
