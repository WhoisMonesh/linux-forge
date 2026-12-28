```bash
grep -n 'LEGACY_DRIFT_SE104' /opt/devsec/kyverno/geo.yaml
sed -i 's|LEGACY_DRIFT_SE104|name: enforce-geo|g' /opt/devsec/kyverno/geo.yaml
cat /opt/devsec/kyverno/geo.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/geo.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE104`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
