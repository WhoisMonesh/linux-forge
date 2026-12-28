```bash
grep -n 'LEGACY_DRIFT_SE099' /opt/devsec/kyverno/fin.yaml
sed -i 's|LEGACY_DRIFT_SE099|name: enforce-fin|g' /opt/devsec/kyverno/fin.yaml
cat /opt/devsec/kyverno/fin.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/fin.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE099`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
