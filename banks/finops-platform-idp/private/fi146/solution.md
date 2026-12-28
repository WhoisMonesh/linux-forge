```bash
grep -n 'LEGACY_DRIFT_FI146' /opt/idp/keda/cli.yaml
sed -i 's|LEGACY_DRIFT_FI146|name: cli-scale|g' /opt/idp/keda/cli.yaml
cat /opt/idp/keda/cli.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/cli.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI146`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
