```bash
grep -n 'LEGACY_DRIFT_SE095' /opt/devsec/kyverno/evt.yaml
sed -i 's|LEGACY_DRIFT_SE095|name: enforce-evt|g' /opt/devsec/kyverno/evt.yaml
cat /opt/devsec/kyverno/evt.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/evt.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE095`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
