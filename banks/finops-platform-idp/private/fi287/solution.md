```bash
grep -n 'LEGACY_DRIFT_FI287' /opt/idp/finops/flow.yaml
sed -i 's|LEGACY_DRIFT_FI287|team: flow|g' /opt/idp/finops/flow.yaml
cat /opt/idp/finops/flow.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/flow.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI287`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
