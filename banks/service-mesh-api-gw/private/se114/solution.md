```bash
grep -n 'LEGACY_DRIFT_SE114' /opt/mesh/mtls/pa-img.yaml
sed -i 's|LEGACY_DRIFT_SE114|name: img-strict|g' /opt/mesh/mtls/pa-img.yaml
cat /opt/mesh/mtls/pa-img.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-img.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE114`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
