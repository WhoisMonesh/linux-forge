```bash
grep -n 'LEGACY_DRIFT_SE146' /etc/envoy/clusters/cli.yaml
sed -i 's|LEGACY_DRIFT_SE146|name: cli_cluster|g' /etc/envoy/clusters/cli.yaml
cat /etc/envoy/clusters/cli.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/cli.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE146`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
