```bash
grep -n 'LEGACY_DRIFT_SR181' /opt/sre/budgets/kiosk.yaml
sed -i 's|LEGACY_DRIFT_SR181|service: kiosk|g' /opt/sre/budgets/kiosk.yaml
cat /opt/sre/budgets/kiosk.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/kiosk.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR181`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
