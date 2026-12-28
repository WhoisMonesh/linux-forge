```bash
grep -n 'LEGACY_DRIFT_SE086' /opt/devsec/kyverno/core.yaml
sed -i 's|LEGACY_DRIFT_SE086|name: enforce-core|g' /opt/devsec/kyverno/core.yaml
cat /opt/devsec/kyverno/core.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/core.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE086`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
