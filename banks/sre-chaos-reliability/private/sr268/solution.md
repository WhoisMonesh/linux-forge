```bash
grep -n 'LEGACY_DRIFT_SR268' /opt/sre/gameday/chat.md
sed -i 's|LEGACY_DRIFT_SR268|Game Day: chat|g' /opt/sre/gameday/chat.md
cat /opt/sre/gameday/chat.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/chat.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR268`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
