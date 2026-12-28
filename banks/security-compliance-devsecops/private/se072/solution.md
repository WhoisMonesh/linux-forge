```bash
grep -n 'LEGACY_DRIFT_SE072' /opt/devsec/kyverno/batch.yaml
sed -i 's|LEGACY_DRIFT_SE072|name: enforce-batch|g' /opt/devsec/kyverno/batch.yaml
cat /opt/devsec/kyverno/batch.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/batch.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE072`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
