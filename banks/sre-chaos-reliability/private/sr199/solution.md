```bash
grep -n 'LEGACY_DRIFT_SR199' /opt/sre/runbooks/boot.md
sed -i 's|LEGACY_DRIFT_SR199|Runbook: boot|g' /opt/sre/runbooks/boot.md
cat /opt/sre/runbooks/boot.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/boot.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR199`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
