```bash
grep -n 'LEGACY_DRIFT_FI158' /opt/idp/keda/exp.yaml
sed -i 's|LEGACY_DRIFT_FI158|name: exp-scale|g' /opt/idp/keda/exp.yaml
cat /opt/idp/keda/exp.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/exp.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI158`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
