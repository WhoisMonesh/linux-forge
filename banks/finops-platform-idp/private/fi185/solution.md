```bash
grep -n 'cost_center_unassigned' /opt/idp/keda/mesh.yaml
sed -i 's|cost_center_unassigned|name: mesh-scale|g' /opt/idp/keda/mesh.yaml
cat /opt/idp/keda/mesh.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/mesh.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
