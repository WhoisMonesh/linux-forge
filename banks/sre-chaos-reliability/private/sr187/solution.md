```bash
grep -n 'LEGACY_DRIFT_SR187' /opt/sre/runbooks/acct.md
sed -i 's|LEGACY_DRIFT_SR187|Runbook: acct|g' /opt/sre/runbooks/acct.md
cat /opt/sre/runbooks/acct.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/acct.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR187`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
