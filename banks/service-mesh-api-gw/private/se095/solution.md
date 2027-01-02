```bash
grep -n 'mtls_mode_disabled' /opt/mesh/mtls/pa-evt.yaml
sed -i 's|mtls_mode_disabled|name: evt-strict|g' /opt/mesh/mtls/pa-evt.yaml
cat /opt/mesh/mtls/pa-evt.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-evt.yaml` contained a drifted/misconfigured value (`mtls_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
