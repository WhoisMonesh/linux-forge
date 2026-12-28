```bash
grep -n 'LEGACY_DRIFT_FI171' /opt/idp/keda/ha.yaml
sed -i 's|LEGACY_DRIFT_FI171|name: ha-scale|g' /opt/idp/keda/ha.yaml
cat /opt/idp/keda/ha.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/ha.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI171`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
