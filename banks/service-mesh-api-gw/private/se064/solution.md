```bash
grep -n 'LEGACY_DRIFT_SE064' /opt/mesh/mtls/pa-adm.yaml
sed -i 's|LEGACY_DRIFT_SE064|name: adm-strict|g' /opt/mesh/mtls/pa-adm.yaml
cat /opt/mesh/mtls/pa-adm.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-adm.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE064`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
