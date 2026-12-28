```bash
grep -n 'LEGACY_DRIFT_SR195' /opt/sre/runbooks/bak.md
sed -i 's|LEGACY_DRIFT_SR195|Runbook: bak|g' /opt/sre/runbooks/bak.md
cat /opt/sre/runbooks/bak.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/bak.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR195`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
