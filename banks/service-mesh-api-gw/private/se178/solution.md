```bash
grep -n 'LEGACY_DRIFT_SE178' /etc/envoy/clusters/inv.yaml
sed -i 's|LEGACY_DRIFT_SE178|name: inv_cluster|g' /etc/envoy/clusters/inv.yaml
cat /etc/envoy/clusters/inv.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/inv.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE178`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
