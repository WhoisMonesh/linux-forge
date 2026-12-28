```bash
grep -n 'LEGACY_DRIFT_FI163' /opt/idp/keda/flow.yaml
sed -i 's|LEGACY_DRIFT_FI163|name: flow-scale|g' /opt/idp/keda/flow.yaml
cat /opt/idp/keda/flow.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/flow.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI163`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
