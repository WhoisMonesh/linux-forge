```bash
grep -n 'LEGACY_DRIFT_SE081' /opt/mesh/mtls/pa-cert.yaml
sed -i 's|LEGACY_DRIFT_SE081|name: cert-strict|g' /opt/mesh/mtls/pa-cert.yaml
cat /opt/mesh/mtls/pa-cert.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-cert.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE081`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
