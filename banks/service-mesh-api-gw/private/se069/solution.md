```bash
grep -n 'LEGACY_DRIFT_SE069' /opt/mesh/mtls/pa-auth.yaml
sed -i 's|LEGACY_DRIFT_SE069|name: auth-strict|g' /opt/mesh/mtls/pa-auth.yaml
cat /opt/mesh/mtls/pa-auth.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-auth.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE069`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
