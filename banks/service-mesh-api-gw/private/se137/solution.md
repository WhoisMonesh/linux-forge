```bash
grep -n 'LEGACY_DRIFT_SE137' /etc/envoy/clusters/boot.yaml
sed -i 's|LEGACY_DRIFT_SE137|name: boot_cluster|g' /etc/envoy/clusters/boot.yaml
cat /etc/envoy/clusters/boot.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/boot.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE137`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
