```bash
grep -n 'LEGACY_DRIFT_SE102' /opt/devsec/kyverno/form.yaml
sed -i 's|LEGACY_DRIFT_SE102|name: enforce-form|g' /opt/devsec/kyverno/form.yaml
cat /opt/devsec/kyverno/form.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/form.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE102`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
