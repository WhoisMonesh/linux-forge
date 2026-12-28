```bash
grep -n 'LEGACY_DRIFT_SE090' /opt/devsec/kyverno/db.yaml
sed -i 's|LEGACY_DRIFT_SE090|name: enforce-db|g' /opt/devsec/kyverno/db.yaml
cat /opt/devsec/kyverno/db.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/db.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE090`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
