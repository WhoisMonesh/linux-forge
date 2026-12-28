```bash
grep -n 'LEGACY_DRIFT_SE110' /opt/devsec/kyverno/hook.yaml
sed -i 's|LEGACY_DRIFT_SE110|name: enforce-hook|g' /opt/devsec/kyverno/hook.yaml
cat /opt/devsec/kyverno/hook.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/hook.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE110`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
