```bash
grep -n 'LEGACY_DRIFT_SR240' /opt/sre/runbooks/inv.md
sed -i 's|LEGACY_DRIFT_SR240|Runbook: inv|g' /opt/sre/runbooks/inv.md
cat /opt/sre/runbooks/inv.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/inv.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR240`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
