```bash
grep -n 'LEGACY_DRIFT_SE083' /opt/devsec/kyverno/ci.yaml
sed -i 's|LEGACY_DRIFT_SE083|name: enforce-ci|g' /opt/devsec/kyverno/ci.yaml
cat /opt/devsec/kyverno/ci.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/ci.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE083`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
