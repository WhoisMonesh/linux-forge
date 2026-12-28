```bash
grep -n 'LEGACY_DRIFT_SE119' /opt/mesh/mtls/pa-kiosk.yaml
sed -i 's|LEGACY_DRIFT_SE119|name: kiosk-strict|g' /opt/mesh/mtls/pa-kiosk.yaml
cat /opt/mesh/mtls/pa-kiosk.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/mtls/pa-kiosk.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE119`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
