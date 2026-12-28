```bash
grep -n 'LEGACY_DRIFT_SE077' /opt/devsec/kyverno/cache.yaml
sed -i 's|LEGACY_DRIFT_SE077|name: enforce-cache|g' /opt/devsec/kyverno/cache.yaml
cat /opt/devsec/kyverno/cache.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/cache.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE077`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
