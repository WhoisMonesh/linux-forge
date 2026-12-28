```bash
grep -n 'LEGACY_DRIFT_SE130' /etc/envoy/clusters/arch.yaml
sed -i 's|LEGACY_DRIFT_SE130|name: arch_cluster|g' /etc/envoy/clusters/arch.yaml
cat /etc/envoy/clusters/arch.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/arch.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE130`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
