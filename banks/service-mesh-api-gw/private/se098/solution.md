```bash
grep -n 'mtls_mode_disabled' /opt/mesh/mtls/pa-file.yaml
sed -i 's|mtls_mode_disabled|name: file-strict|g' /opt/mesh/mtls/pa-file.yaml
cat /opt/mesh/mtls/pa-file.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-file.yaml` contained a drifted/misconfigured value (`mtls_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
