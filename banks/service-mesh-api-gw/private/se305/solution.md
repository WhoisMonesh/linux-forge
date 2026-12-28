```bash
grep -n 'LEGACY_DRIFT_SE305' /etc/apisix/upstreams/kiosk.yaml
sed -i 's|LEGACY_DRIFT_SE305|id: kiosk-up|g' /etc/apisix/upstreams/kiosk.yaml
cat /etc/apisix/upstreams/kiosk.yaml
```

**Root cause & fix:** The pre-staged file `/etc/apisix/upstreams/kiosk.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE305`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
