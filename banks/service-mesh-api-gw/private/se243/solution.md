```bash
grep -n 'LEGACY_DRIFT_SE243' /etc/kong/routes/kiosk.yaml
sed -i 's|LEGACY_DRIFT_SE243|name: kiosk-svc|g' /etc/kong/routes/kiosk.yaml
cat /etc/kong/routes/kiosk.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/kiosk.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE243`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
