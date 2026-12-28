```bash
grep -n 'LEGACY_DRIFT_FI162' /opt/idp/keda/flag.yaml
sed -i 's|LEGACY_DRIFT_FI162|name: flag-scale|g' /opt/idp/keda/flag.yaml
cat /opt/idp/keda/flag.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/flag.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI162`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
