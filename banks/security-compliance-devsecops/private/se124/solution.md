```bash
grep -n 'LEGACY_DRIFT_SE124' /opt/devsec/kyverno/meta.yaml
sed -i 's|LEGACY_DRIFT_SE124|name: enforce-meta|g' /opt/devsec/kyverno/meta.yaml
cat /opt/devsec/kyverno/meta.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/meta.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE124`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
