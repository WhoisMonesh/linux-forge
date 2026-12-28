```bash
grep -n 'LEGACY_DRIFT_SE122' /opt/devsec/kyverno/map.yaml
sed -i 's|LEGACY_DRIFT_SE122|name: enforce-map|g' /opt/devsec/kyverno/map.yaml
cat /opt/devsec/kyverno/map.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/map.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE122`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
