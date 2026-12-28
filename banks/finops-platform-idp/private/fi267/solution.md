```bash
grep -n 'LEGACY_DRIFT_FI267' /opt/idp/finops/cert.yaml
sed -i 's|LEGACY_DRIFT_FI267|team: cert|g' /opt/idp/finops/cert.yaml
cat /opt/idp/finops/cert.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/cert.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI267`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
