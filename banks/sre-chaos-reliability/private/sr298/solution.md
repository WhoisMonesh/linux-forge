```bash
grep -n 'LEGACY_DRIFT_SR298' /opt/sre/gameday/iam.md
sed -i 's|LEGACY_DRIFT_SR298|Game Day: iam|g' /opt/sre/gameday/iam.md
cat /opt/sre/gameday/iam.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/gameday/iam.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR298`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
