```bash
grep -n 'LEGACY_DRIFT_SR254' /opt/sre/gameday/arch.md
sed -i 's|LEGACY_DRIFT_SR254|Game Day: arch|g' /opt/sre/gameday/arch.md
cat /opt/sre/gameday/arch.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/arch.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR254`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
