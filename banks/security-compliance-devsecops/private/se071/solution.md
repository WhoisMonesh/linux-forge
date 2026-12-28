```bash
grep -n 'LEGACY_DRIFT_SE071' /opt/devsec/kyverno/bak.yaml
sed -i 's|LEGACY_DRIFT_SE071|name: enforce-bak|g' /opt/devsec/kyverno/bak.yaml
cat /opt/devsec/kyverno/bak.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/bak.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE071`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
