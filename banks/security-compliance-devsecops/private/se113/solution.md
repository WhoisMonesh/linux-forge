```bash
grep -n 'LEGACY_DRIFT_SE113' /opt/devsec/kyverno/idx.yaml
sed -i 's|LEGACY_DRIFT_SE113|name: enforce-idx|g' /opt/devsec/kyverno/idx.yaml
cat /opt/devsec/kyverno/idx.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/idx.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE113`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
