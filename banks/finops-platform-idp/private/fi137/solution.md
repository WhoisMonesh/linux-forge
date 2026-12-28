```bash
grep -n 'LEGACY_DRIFT_FI137' /opt/idp/keda/boot.yaml
sed -i 's|LEGACY_DRIFT_FI137|name: boot-scale|g' /opt/idp/keda/boot.yaml
cat /opt/idp/keda/boot.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/boot.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI137`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
