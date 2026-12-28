```bash
grep -n 'LEGACY_DRIFT_SE067' /opt/devsec/kyverno/app.yaml
sed -i 's|LEGACY_DRIFT_SE067|name: enforce-app|g' /opt/devsec/kyverno/app.yaml
cat /opt/devsec/kyverno/app.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/app.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE067`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
