```bash
grep -n 'LEGACY_DRIFT_SR057' /opt/chaos/pod/kiosk.yaml
sed -i 's|LEGACY_DRIFT_SR057|name: kill-kiosk|g' /opt/chaos/pod/kiosk.yaml
cat /opt/chaos/pod/kiosk.yaml
```

**Root cause & fix:** The pre-staged file `/opt/chaos/pod/kiosk.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR057`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
