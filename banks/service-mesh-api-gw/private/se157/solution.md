```bash
grep -n 'LEGACY_DRIFT_SE157' /etc/envoy/clusters/evt.yaml
sed -i 's|LEGACY_DRIFT_SE157|name: evt_cluster|g' /etc/envoy/clusters/evt.yaml
cat /etc/envoy/clusters/evt.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/evt.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE157`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
