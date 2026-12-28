```bash
grep -n 'LEGACY_DRIFT_SE098' /opt/devsec/kyverno/file.yaml
sed -i 's|LEGACY_DRIFT_SE098|name: enforce-file|g' /opt/devsec/kyverno/file.yaml
cat /opt/devsec/kyverno/file.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/file.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE098`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
