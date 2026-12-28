```bash
grep -n 'LEGACY_DRIFT_SE168' /etc/envoy/clusters/gql.yaml
sed -i 's|LEGACY_DRIFT_SE168|name: gql_cluster|g' /etc/envoy/clusters/gql.yaml
cat /etc/envoy/clusters/gql.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/gql.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE168`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
