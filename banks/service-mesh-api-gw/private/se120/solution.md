```bash
grep -n 'mtls_mode_disabled' /opt/mesh/mtls/pa-log.yaml
sed -i 's|mtls_mode_disabled|name: log-strict|g' /opt/mesh/mtls/pa-log.yaml
cat /opt/mesh/mtls/pa-log.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-log.yaml` contained a drifted/misconfigured value (`mtls_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
