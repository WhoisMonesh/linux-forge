```bash
grep -n 'LEGACY_DRIFT_SE181' /etc/envoy/clusters/kiosk.yaml
sed -i 's|LEGACY_DRIFT_SE181|name: kiosk_cluster|g' /etc/envoy/clusters/kiosk.yaml
cat /etc/envoy/clusters/kiosk.yaml
```

**Root cause & fix:** The pre-staged file `/etc/envoy/clusters/kiosk.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE181`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
