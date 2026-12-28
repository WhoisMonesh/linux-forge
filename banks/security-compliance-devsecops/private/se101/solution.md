```bash
grep -n 'LEGACY_DRIFT_SE101' /opt/devsec/kyverno/flow.yaml
sed -i 's|LEGACY_DRIFT_SE101|name: enforce-flow|g' /opt/devsec/kyverno/flow.yaml
cat /opt/devsec/kyverno/flow.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/flow.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE101`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
