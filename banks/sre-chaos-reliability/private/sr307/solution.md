```bash
grep -n 'LEGACY_DRIFT_SR307' /opt/sre/gameday/mail.md
sed -i 's|LEGACY_DRIFT_SR307|Game Day: mail|g' /opt/sre/gameday/mail.md
cat /opt/sre/gameday/mail.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/mail.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR307`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
