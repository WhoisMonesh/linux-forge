```bash
grep -n 'LEGACY_DRIFT_SE072' /opt/mesh/mtls/pa-batch.yaml
sed -i 's|LEGACY_DRIFT_SE072|name: batch-strict|g' /opt/mesh/mtls/pa-batch.yaml
cat /opt/mesh/mtls/pa-batch.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-batch.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE072`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
