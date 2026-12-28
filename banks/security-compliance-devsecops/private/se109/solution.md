```bash
grep -n 'LEGACY_DRIFT_SE109' /opt/devsec/kyverno/ha.yaml
sed -i 's|LEGACY_DRIFT_SE109|name: enforce-ha|g' /opt/devsec/kyverno/ha.yaml
cat /opt/devsec/kyverno/ha.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/ha.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE109`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
