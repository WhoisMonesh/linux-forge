```bash
grep -n 'cost_center_unassigned' /opt/idp/crossplane/mesh.yaml
sed -i 's|cost_center_unassigned|name: mesh-db|g' /opt/idp/crossplane/mesh.yaml
cat /opt/idp/crossplane/mesh.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/mesh.yaml` contained a drifted/misconfigured value (`cost_center_unassigned`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
