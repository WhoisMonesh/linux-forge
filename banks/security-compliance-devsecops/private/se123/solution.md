```bash
grep -n 'LEGACY_DRIFT_SE123' /opt/devsec/kyverno/mesh.yaml
sed -i 's|LEGACY_DRIFT_SE123|name: enforce-mesh|g' /opt/devsec/kyverno/mesh.yaml
cat /opt/devsec/kyverno/mesh.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/mesh.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE123`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
