```bash
grep -n 'LEGACY_DRIFT_SR271' /opt/sre/gameday/cms.md
sed -i 's|LEGACY_DRIFT_SR271|Game Day: cms|g' /opt/sre/gameday/cms.md
cat /opt/sre/gameday/cms.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/cms.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR271`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
