```bash
grep -n 'LEGACY_DRIFT_FI304' /opt/idp/finops/key.yaml
sed -i 's|LEGACY_DRIFT_FI304|team: key|g' /opt/idp/finops/key.yaml
cat /opt/idp/finops/key.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/key.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI304`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
