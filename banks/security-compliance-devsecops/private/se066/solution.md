```bash
grep -n 'LEGACY_DRIFT_SE066' /opt/devsec/kyverno/api.yaml
sed -i 's|LEGACY_DRIFT_SE066|name: enforce-api|g' /opt/devsec/kyverno/api.yaml
cat /opt/devsec/kyverno/api.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/api.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE066`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
