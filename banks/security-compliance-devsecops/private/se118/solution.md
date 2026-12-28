```bash
grep -n 'LEGACY_DRIFT_SE118' /opt/devsec/kyverno/key.yaml
sed -i 's|LEGACY_DRIFT_SE118|name: enforce-key|g' /opt/devsec/kyverno/key.yaml
cat /opt/devsec/kyverno/key.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/key.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE118`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
