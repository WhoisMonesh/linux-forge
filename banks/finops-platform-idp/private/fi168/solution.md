```bash
grep -n 'LEGACY_DRIFT_FI168' /opt/idp/keda/gql.yaml
sed -i 's|LEGACY_DRIFT_FI168|name: gql-scale|g' /opt/idp/keda/gql.yaml
cat /opt/idp/keda/gql.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/keda/gql.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI168`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
