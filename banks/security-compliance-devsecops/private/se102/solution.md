```bash
grep -n 'insecure_default_cfg' /opt/devsec/kyverno/form.yaml
sed -i 's|insecure_default_cfg|name: enforce-form|g' /opt/devsec/kyverno/form.yaml
cat /opt/devsec/kyverno/form.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/form.yaml` contained a drifted/misconfigured value (`insecure_default_cfg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
