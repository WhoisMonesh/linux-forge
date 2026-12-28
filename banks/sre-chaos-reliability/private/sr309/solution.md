```bash
grep -n 'LEGACY_DRIFT_SR309' /opt/sre/gameday/mesh.md
sed -i 's|LEGACY_DRIFT_SR309|Game Day: mesh|g' /opt/sre/gameday/mesh.md
cat /opt/sre/gameday/mesh.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/mesh.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR309`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
