```bash
grep -n 'LEGACY_DRIFT_SE084' /opt/mesh/mtls/pa-cli.yaml
sed -i 's|LEGACY_DRIFT_SE084|name: cli-strict|g' /opt/mesh/mtls/pa-cli.yaml
cat /opt/mesh/mtls/pa-cli.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-cli.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE084`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
