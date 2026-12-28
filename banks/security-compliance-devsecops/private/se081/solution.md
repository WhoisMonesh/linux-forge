```bash
grep -n 'LEGACY_DRIFT_SE081' /opt/devsec/kyverno/cert.yaml
sed -i 's|LEGACY_DRIFT_SE081|name: enforce-cert|g' /opt/devsec/kyverno/cert.yaml
cat /opt/devsec/kyverno/cert.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/cert.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE081`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
