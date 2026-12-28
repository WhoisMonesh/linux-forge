```bash
grep -n 'LEGACY_DRIFT_SR185' /opt/sre/budgets/mesh.yaml
sed -i 's|LEGACY_DRIFT_SR185|service: mesh|g' /opt/sre/budgets/mesh.yaml
cat /opt/sre/budgets/mesh.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/mesh.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR185`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
