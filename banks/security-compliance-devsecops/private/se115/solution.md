```bash
grep -n 'LEGACY_DRIFT_SE115' /opt/devsec/kyverno/ing.yaml
sed -i 's|LEGACY_DRIFT_SE115|name: enforce-ing|g' /opt/devsec/kyverno/ing.yaml
cat /opt/devsec/kyverno/ing.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/ing.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE115`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
