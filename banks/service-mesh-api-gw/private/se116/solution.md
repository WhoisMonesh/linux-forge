```bash
grep -n 'mtls_mode_disabled' /opt/mesh/mtls/pa-inv.yaml
sed -i 's|mtls_mode_disabled|name: inv-strict|g' /opt/mesh/mtls/pa-inv.yaml
cat /opt/mesh/mtls/pa-inv.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-inv.yaml` contained a drifted/misconfigured value (`mtls_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
