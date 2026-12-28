```bash
grep -n 'LEGACY_DRIFT_FI123' /opt/idp/crossplane/mesh.yaml
sed -i 's|LEGACY_DRIFT_FI123|name: mesh-db|g' /opt/idp/crossplane/mesh.yaml
cat /opt/idp/crossplane/mesh.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/mesh.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI123`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
