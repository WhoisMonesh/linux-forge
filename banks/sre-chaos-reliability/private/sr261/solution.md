```bash
grep -n 'LEGACY_DRIFT_SR261' /opt/sre/gameday/boot.md
sed -i 's|LEGACY_DRIFT_SR261|Game Day: boot|g' /opt/sre/gameday/boot.md
cat /opt/sre/gameday/boot.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/boot.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR261`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
