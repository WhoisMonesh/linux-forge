```bash
grep -n 'LEGACY_DRIFT_SE100' /opt/devsec/kyverno/flag.yaml
sed -i 's|LEGACY_DRIFT_SE100|name: enforce-flag|g' /opt/devsec/kyverno/flag.yaml
cat /opt/devsec/kyverno/flag.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/flag.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE100`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
