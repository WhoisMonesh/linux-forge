```bash
grep -n 'insecure_default_cfg' /opt/devsec/kyverno/alert.yaml
sed -i 's|insecure_default_cfg|name: enforce-alert|g' /opt/devsec/kyverno/alert.yaml
cat /opt/devsec/kyverno/alert.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/alert.yaml` contained a drifted/misconfigured value (`insecure_default_cfg`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
