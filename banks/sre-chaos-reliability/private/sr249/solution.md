```bash
grep -n 'LEGACY_DRIFT_SR249' /opt/sre/gameday/acct.md
sed -i 's|LEGACY_DRIFT_SR249|Game Day: acct|g' /opt/sre/gameday/acct.md
cat /opt/sre/gameday/acct.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/acct.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR249`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
