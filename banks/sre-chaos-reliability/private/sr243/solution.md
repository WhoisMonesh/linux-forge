```bash
grep -n 'LEGACY_DRIFT_SR243' /opt/sre/runbooks/kiosk.md
sed -i 's|LEGACY_DRIFT_SR243|Runbook: kiosk|g' /opt/sre/runbooks/kiosk.md
cat /opt/sre/runbooks/kiosk.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/kiosk.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR243`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
