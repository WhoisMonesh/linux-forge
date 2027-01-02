```bash
grep -n 'mtls_mode_disabled' /etc/envoy/clusters/gql.yaml
sed -i 's|mtls_mode_disabled|name: gql_cluster|g' /etc/envoy/clusters/gql.yaml
cat /etc/envoy/clusters/gql.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/gql.yaml` contained a drifted/misconfigured value (`mtls_mode_disabled`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
