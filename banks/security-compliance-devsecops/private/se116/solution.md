```bash
grep -n 'LEGACY_DRIFT_SE116' /opt/devsec/kyverno/inv.yaml
sed -i 's|LEGACY_DRIFT_SE116|name: enforce-inv|g' /opt/devsec/kyverno/inv.yaml
cat /opt/devsec/kyverno/inv.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/inv.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE116`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
