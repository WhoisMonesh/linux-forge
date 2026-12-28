```bash
grep -n 'LEGACY_DRIFT_SE108' /opt/devsec/kyverno/gw.yaml
sed -i 's|LEGACY_DRIFT_SE108|name: enforce-gw|g' /opt/devsec/kyverno/gw.yaml
cat /opt/devsec/kyverno/gw.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/gw.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE108`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
