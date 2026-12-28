```bash
grep -n 'LEGACY_DRIFT_SR221' /opt/sre/runbooks/fed.md
sed -i 's|LEGACY_DRIFT_SR221|Runbook: fed|g' /opt/sre/runbooks/fed.md
cat /opt/sre/runbooks/fed.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/fed.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR221`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
