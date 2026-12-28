```bash
grep -n 'LEGACY_DRIFT_SE089' /opt/devsec/kyverno/data.yaml
sed -i 's|LEGACY_DRIFT_SE089|name: enforce-data|g' /opt/devsec/kyverno/data.yaml
cat /opt/devsec/kyverno/data.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/data.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE089`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
