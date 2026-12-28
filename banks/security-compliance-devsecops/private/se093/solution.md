```bash
grep -n 'LEGACY_DRIFT_SE093' /opt/devsec/kyverno/edge.yaml
sed -i 's|LEGACY_DRIFT_SE093|name: enforce-edge|g' /opt/devsec/kyverno/edge.yaml
cat /opt/devsec/kyverno/edge.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/edge.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE093`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
