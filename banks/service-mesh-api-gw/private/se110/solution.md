```bash
grep -n 'LEGACY_DRIFT_SE110' /opt/mesh/mtls/pa-hook.yaml
sed -i 's|LEGACY_DRIFT_SE110|name: hook-strict|g' /opt/mesh/mtls/pa-hook.yaml
cat /opt/mesh/mtls/pa-hook.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-hook.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE110`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
