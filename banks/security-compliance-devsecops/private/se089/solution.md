```bash
grep -n 'insecure_default_cfg' /opt/devsec/kyverno/data.yaml
sed -i 's|insecure_default_cfg|name: enforce-data|g' /opt/devsec/kyverno/data.yaml
cat /opt/devsec/kyverno/data.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/data.yaml` contained a drifted/misconfigured value (`insecure_default_cfg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
