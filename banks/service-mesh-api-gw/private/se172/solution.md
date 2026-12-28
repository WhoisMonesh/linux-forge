```bash
grep -n 'LEGACY_DRIFT_SE172' /etc/envoy/clusters/hook.yaml
sed -i 's|LEGACY_DRIFT_SE172|name: hook_cluster|g' /etc/envoy/clusters/hook.yaml
cat /etc/envoy/clusters/hook.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/hook.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE172`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
