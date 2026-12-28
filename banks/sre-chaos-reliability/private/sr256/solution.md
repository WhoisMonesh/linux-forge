```bash
grep -n 'LEGACY_DRIFT_SR256' /opt/sre/gameday/auto.md
sed -i 's|LEGACY_DRIFT_SR256|Game Day: auto|g' /opt/sre/gameday/auto.md
cat /opt/sre/gameday/auto.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/auto.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR256`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
