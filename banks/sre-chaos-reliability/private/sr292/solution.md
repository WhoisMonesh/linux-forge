```bash
grep -n 'LEGACY_DRIFT_SR292' /opt/sre/gameday/gql.md
sed -i 's|LEGACY_DRIFT_SR292|Game Day: gql|g' /opt/sre/gameday/gql.md
cat /opt/sre/gameday/gql.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/gql.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR292`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
