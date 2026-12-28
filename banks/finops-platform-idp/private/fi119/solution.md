```bash
grep -n 'LEGACY_DRIFT_FI119' /opt/idp/crossplane/kiosk.yaml
sed -i 's|LEGACY_DRIFT_FI119|name: kiosk-db|g' /opt/idp/crossplane/kiosk.yaml
cat /opt/idp/crossplane/kiosk.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/kiosk.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI119`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
