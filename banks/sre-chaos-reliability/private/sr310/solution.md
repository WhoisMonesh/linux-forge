```bash
grep -n 'LEGACY_DRIFT_SR310' /opt/sre/gameday/meta.md
sed -i 's|LEGACY_DRIFT_SR310|Game Day: meta|g' /opt/sre/gameday/meta.md
cat /opt/sre/gameday/meta.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/meta.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR310`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
