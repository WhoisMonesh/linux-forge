```bash
grep -n 'LEGACY_DRIFT_SR234' /opt/sre/runbooks/hook.md
sed -i 's|LEGACY_DRIFT_SR234|Runbook: hook|g' /opt/sre/runbooks/hook.md
cat /opt/sre/runbooks/hook.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/hook.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR234`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
