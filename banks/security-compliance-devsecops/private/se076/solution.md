```bash
grep -n 'LEGACY_DRIFT_SE076' /opt/devsec/kyverno/bus.yaml
sed -i 's|LEGACY_DRIFT_SE076|name: enforce-bus|g' /opt/devsec/kyverno/bus.yaml
cat /opt/devsec/kyverno/bus.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/bus.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE076`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
