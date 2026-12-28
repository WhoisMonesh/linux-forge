```bash
grep -n 'LEGACY_DRIFT_SR305' /opt/sre/gameday/kiosk.md
sed -i 's|LEGACY_DRIFT_SR305|Game Day: kiosk|g' /opt/sre/gameday/kiosk.md
cat /opt/sre/gameday/kiosk.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/kiosk.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR305`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
