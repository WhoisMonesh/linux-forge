```bash
grep -n 'LEGACY_DRIFT_FI282' /opt/idp/finops/exp.yaml
sed -i 's|LEGACY_DRIFT_FI282|team: exp|g' /opt/idp/finops/exp.yaml
cat /opt/idp/finops/exp.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/exp.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI282`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
