```bash
grep -n 'insecure_default_cfg' /opt/devsec/kyverno/batch.yaml
sed -i 's|insecure_default_cfg|name: enforce-batch|g' /opt/devsec/kyverno/batch.yaml
cat /opt/devsec/kyverno/batch.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/batch.yaml` contained a drifted/misconfigured value (`insecure_default_cfg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
