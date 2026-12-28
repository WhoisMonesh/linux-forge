```bash
grep -n 'LEGACY_DRIFT_FI305' /opt/idp/finops/kiosk.yaml
sed -i 's|LEGACY_DRIFT_FI305|team: kiosk|g' /opt/idp/finops/kiosk.yaml
cat /opt/idp/finops/kiosk.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/kiosk.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI305`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
