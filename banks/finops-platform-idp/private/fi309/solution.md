```bash
grep -n 'LEGACY_DRIFT_FI309' /opt/idp/finops/mesh.yaml
sed -i 's|LEGACY_DRIFT_FI309|team: mesh|g' /opt/idp/finops/mesh.yaml
cat /opt/idp/finops/mesh.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/mesh.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI309`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
