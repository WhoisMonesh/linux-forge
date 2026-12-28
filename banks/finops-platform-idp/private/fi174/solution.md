```bash
grep -n 'LEGACY_DRIFT_FI174' /opt/idp/keda/iam.yaml
sed -i 's|LEGACY_DRIFT_FI174|name: iam-scale|g' /opt/idp/keda/iam.yaml
cat /opt/idp/keda/iam.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/iam.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI174`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
