```bash
grep -n 'LEGACY_DRIFT_SR291' /opt/sre/gameday/git.md
sed -i 's|LEGACY_DRIFT_SR291|Game Day: git|g' /opt/sre/gameday/git.md
cat /opt/sre/gameday/git.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/git.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR291`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
