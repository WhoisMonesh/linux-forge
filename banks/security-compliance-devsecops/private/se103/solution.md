```bash
grep -n 'LEGACY_DRIFT_SE103' /opt/devsec/kyverno/fw.yaml
sed -i 's|LEGACY_DRIFT_SE103|name: enforce-fw|g' /opt/devsec/kyverno/fw.yaml
cat /opt/devsec/kyverno/fw.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/fw.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE103`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
