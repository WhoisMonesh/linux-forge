```bash
grep -n 'LEGACY_DRIFT_FI279' /opt/idp/finops/edge.yaml
sed -i 's|LEGACY_DRIFT_FI279|team: edge|g' /opt/idp/finops/edge.yaml
cat /opt/idp/finops/edge.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/edge.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI279`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
