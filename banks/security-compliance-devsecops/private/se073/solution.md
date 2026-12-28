```bash
grep -n 'LEGACY_DRIFT_SE073' /opt/devsec/kyverno/bill.yaml
sed -i 's|LEGACY_DRIFT_SE073|name: enforce-bill|g' /opt/devsec/kyverno/bill.yaml
cat /opt/devsec/kyverno/bill.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/bill.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE073`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
