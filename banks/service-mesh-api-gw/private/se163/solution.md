```bash
grep -n 'LEGACY_DRIFT_SE163' /etc/envoy/clusters/flow.yaml
sed -i 's|LEGACY_DRIFT_SE163|name: flow_cluster|g' /etc/envoy/clusters/flow.yaml
cat /etc/envoy/clusters/flow.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/flow.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE163`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
