```bash
grep -n 'LEGACY_DRIFT_FI133' /opt/idp/keda/bak.yaml
sed -i 's|LEGACY_DRIFT_FI133|name: bak-scale|g' /opt/idp/keda/bak.yaml
cat /opt/idp/keda/bak.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/bak.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI133`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
