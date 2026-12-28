```bash
grep -n 'LEGACY_DRIFT_SE097' /opt/devsec/kyverno/fed.yaml
sed -i 's|LEGACY_DRIFT_SE097|name: enforce-fed|g' /opt/devsec/kyverno/fed.yaml
cat /opt/devsec/kyverno/fed.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/fed.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE097`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
