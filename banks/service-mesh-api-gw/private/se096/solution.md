```bash
grep -n 'mtls_mode_disabled' /opt/mesh/mtls/pa-exp.yaml
sed -i 's|mtls_mode_disabled|name: exp-strict|g' /opt/mesh/mtls/pa-exp.yaml
cat /opt/mesh/mtls/pa-exp.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-exp.yaml` contained a drifted/misconfigured value (`mtls_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
