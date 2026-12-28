```bash
grep -n 'LEGACY_DRIFT_SR189' /opt/sre/runbooks/alert.md
sed -i 's|LEGACY_DRIFT_SR189|Runbook: alert|g' /opt/sre/runbooks/alert.md
cat /opt/sre/runbooks/alert.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/alert.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR189`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
