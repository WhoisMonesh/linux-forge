```bash
grep -n 'LEGACY_DRIFT_SE120' /opt/devsec/kyverno/log.yaml
sed -i 's|LEGACY_DRIFT_SE120|name: enforce-log|g' /opt/devsec/kyverno/log.yaml
cat /opt/devsec/kyverno/log.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/log.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE120`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
