```bash
grep -n 'LEGACY_DRIFT_FI140' /opt/idp/keda/calc.yaml
sed -i 's|LEGACY_DRIFT_FI140|name: calc-scale|g' /opt/idp/keda/calc.yaml
cat /opt/idp/keda/calc.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/calc.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI140`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
