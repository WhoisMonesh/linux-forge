```bash
grep -n 'LEGACY_DRIFT_SE074' /opt/devsec/kyverno/blob.yaml
sed -i 's|LEGACY_DRIFT_SE074|name: enforce-blob|g' /opt/devsec/kyverno/blob.yaml
cat /opt/devsec/kyverno/blob.yaml
```

**Root cause & fix:** The pre-staged file `/opt/devsec/kyverno/blob.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE074`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
