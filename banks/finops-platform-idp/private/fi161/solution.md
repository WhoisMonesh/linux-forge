```bash
grep -n 'LEGACY_DRIFT_FI161' /opt/idp/keda/fin.yaml
sed -i 's|LEGACY_DRIFT_FI161|name: fin-scale|g' /opt/idp/keda/fin.yaml
cat /opt/idp/keda/fin.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/fin.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI161`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
