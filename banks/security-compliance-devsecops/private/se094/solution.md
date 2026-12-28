```bash
grep -n 'LEGACY_DRIFT_SE094' /opt/devsec/kyverno/etl.yaml
sed -i 's|LEGACY_DRIFT_SE094|name: enforce-etl|g' /opt/devsec/kyverno/etl.yaml
cat /opt/devsec/kyverno/etl.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/etl.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE094`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
