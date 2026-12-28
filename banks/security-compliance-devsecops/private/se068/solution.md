```bash
grep -n 'LEGACY_DRIFT_SE068' /opt/devsec/kyverno/arch.yaml
sed -i 's|LEGACY_DRIFT_SE068|name: enforce-arch|g' /opt/devsec/kyverno/arch.yaml
cat /opt/devsec/kyverno/arch.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/arch.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE068`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
