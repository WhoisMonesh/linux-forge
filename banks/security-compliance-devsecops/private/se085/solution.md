```bash
grep -n 'LEGACY_DRIFT_SE085' /opt/devsec/kyverno/cms.yaml
sed -i 's|LEGACY_DRIFT_SE085|name: enforce-cms|g' /opt/devsec/kyverno/cms.yaml
cat /opt/devsec/kyverno/cms.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/cms.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE085`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
