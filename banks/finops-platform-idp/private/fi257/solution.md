```bash
grep -n 'LEGACY_DRIFT_FI257' /opt/idp/finops/bak.yaml
sed -i 's|LEGACY_DRIFT_FI257|team: bak|g' /opt/idp/finops/bak.yaml
cat /opt/idp/finops/bak.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/bak.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI257`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
