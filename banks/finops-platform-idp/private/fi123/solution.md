```bash
grep -n 'deprecated_policy_val' /opt/idp/crossplane/mesh.yaml
sed -i 's|deprecated_policy_val|name: mesh-db|g' /opt/idp/crossplane/mesh.yaml
cat /opt/idp/crossplane/mesh.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/mesh.yaml` contained a drifted/misconfigured value (`deprecated_policy_val`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
