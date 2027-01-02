```bash
grep -n 'mtls_mode_disabled' /opt/mesh/mtls/pa-cache.yaml
sed -i 's|mtls_mode_disabled|name: cache-strict|g' /opt/mesh/mtls/pa-cache.yaml
cat /opt/mesh/mtls/pa-cache.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-cache.yaml` contained a drifted/misconfigured value (`mtls_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
