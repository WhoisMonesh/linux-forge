```bash
grep -n 'cost_center_unassigned' /opt/idp/finops/mesh.yaml
sed -i 's|cost_center_unassigned|team: mesh|g' /opt/idp/finops/mesh.yaml
cat /opt/idp/finops/mesh.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/mesh.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
