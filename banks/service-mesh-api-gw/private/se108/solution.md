```bash
grep -n 'mtls_mode_disabled' /opt/mesh/mtls/pa-gw.yaml
sed -i 's|mtls_mode_disabled|name: gw-strict|g' /opt/mesh/mtls/pa-gw.yaml
cat /opt/mesh/mtls/pa-gw.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-gw.yaml` contained a drifted/misconfigured value (`mtls_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
