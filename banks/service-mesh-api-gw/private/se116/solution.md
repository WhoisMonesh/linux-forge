```bash
grep -n 'LEGACY_DRIFT_SE116' /opt/mesh/mtls/pa-inv.yaml
sed -i 's|LEGACY_DRIFT_SE116|name: inv-strict|g' /opt/mesh/mtls/pa-inv.yaml
cat /opt/mesh/mtls/pa-inv.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-inv.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE116`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
