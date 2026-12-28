```bash
grep -n 'LEGACY_DRIFT_SR244' /opt/sre/runbooks/log.md
sed -i 's|LEGACY_DRIFT_SR244|Runbook: log|g' /opt/sre/runbooks/log.md
cat /opt/sre/runbooks/log.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/log.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR244`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
