```bash
grep -n 'LEGACY_DRIFT_SR245' /opt/sre/runbooks/mail.md
sed -i 's|LEGACY_DRIFT_SR245|Runbook: mail|g' /opt/sre/runbooks/mail.md
cat /opt/sre/runbooks/mail.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/mail.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR245`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
