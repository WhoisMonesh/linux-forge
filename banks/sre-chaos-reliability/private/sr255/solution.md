```bash
grep -n 'LEGACY_DRIFT_SR255' /opt/sre/gameday/auth.md
sed -i 's|LEGACY_DRIFT_SR255|Game Day: auth|g' /opt/sre/gameday/auth.md
cat /opt/sre/gameday/auth.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/auth.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR255`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
