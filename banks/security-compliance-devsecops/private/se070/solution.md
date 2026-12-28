```bash
grep -n 'LEGACY_DRIFT_SE070' /opt/devsec/kyverno/auto.yaml
sed -i 's|LEGACY_DRIFT_SE070|name: enforce-auto|g' /opt/devsec/kyverno/auto.yaml
cat /opt/devsec/kyverno/auto.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/auto.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE070`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
