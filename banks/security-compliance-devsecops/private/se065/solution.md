```bash
grep -n 'LEGACY_DRIFT_SE065' /opt/devsec/kyverno/alert.yaml
sed -i 's|LEGACY_DRIFT_SE065|name: enforce-alert|g' /opt/devsec/kyverno/alert.yaml
cat /opt/devsec/kyverno/alert.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/alert.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE065`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
