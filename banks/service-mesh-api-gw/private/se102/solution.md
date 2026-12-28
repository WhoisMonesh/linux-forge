```bash
grep -n 'LEGACY_DRIFT_SE102' /opt/mesh/mtls/pa-form.yaml
sed -i 's|LEGACY_DRIFT_SE102|name: form-strict|g' /opt/mesh/mtls/pa-form.yaml
cat /opt/mesh/mtls/pa-form.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-form.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE102`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
