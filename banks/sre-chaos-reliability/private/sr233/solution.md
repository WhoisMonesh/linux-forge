```bash
grep -n 'LEGACY_DRIFT_SR233' /opt/sre/runbooks/ha.md
sed -i 's|LEGACY_DRIFT_SR233|Runbook: ha|g' /opt/sre/runbooks/ha.md
cat /opt/sre/runbooks/ha.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/ha.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR233`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
