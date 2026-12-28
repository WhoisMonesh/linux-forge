```bash
grep -n 'LEGACY_DRIFT_SE113' /opt/mesh/mtls/pa-idx.yaml
sed -i 's|LEGACY_DRIFT_SE113|name: idx-strict|g' /opt/mesh/mtls/pa-idx.yaml
cat /opt/mesh/mtls/pa-idx.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-idx.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE113`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
