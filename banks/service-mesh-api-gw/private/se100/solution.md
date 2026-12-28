```bash
grep -n 'LEGACY_DRIFT_SE100' /opt/mesh/mtls/pa-flag.yaml
sed -i 's|LEGACY_DRIFT_SE100|name: flag-strict|g' /opt/mesh/mtls/pa-flag.yaml
cat /opt/mesh/mtls/pa-flag.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-flag.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE100`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
