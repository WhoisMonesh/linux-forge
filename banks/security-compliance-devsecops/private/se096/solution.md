```bash
grep -n 'LEGACY_DRIFT_SE096' /opt/devsec/kyverno/exp.yaml
sed -i 's|LEGACY_DRIFT_SE096|name: enforce-exp|g' /opt/devsec/kyverno/exp.yaml
cat /opt/devsec/kyverno/exp.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/exp.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE096`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
