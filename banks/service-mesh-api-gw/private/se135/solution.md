```bash
grep -n 'LEGACY_DRIFT_SE135' /etc/envoy/clusters/bill.yaml
sed -i 's|LEGACY_DRIFT_SE135|name: bill_cluster|g' /etc/envoy/clusters/bill.yaml
cat /etc/envoy/clusters/bill.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/bill.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE135`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
