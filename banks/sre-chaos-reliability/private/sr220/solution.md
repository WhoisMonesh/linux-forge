```bash
grep -n 'LEGACY_DRIFT_SR220' /opt/sre/runbooks/exp.md
sed -i 's|LEGACY_DRIFT_SR220|Runbook: exp|g' /opt/sre/runbooks/exp.md
cat /opt/sre/runbooks/exp.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/exp.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR220`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
