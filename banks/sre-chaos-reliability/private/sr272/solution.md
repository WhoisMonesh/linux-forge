```bash
grep -n 'LEGACY_DRIFT_SR272' /opt/sre/gameday/core.md
sed -i 's|LEGACY_DRIFT_SR272|Game Day: core|g' /opt/sre/gameday/core.md
cat /opt/sre/gameday/core.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/core.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR272`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
