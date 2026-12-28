```bash
grep -n 'LEGACY_DRIFT_SR206' /opt/sre/runbooks/chat.md
sed -i 's|LEGACY_DRIFT_SR206|Runbook: chat|g' /opt/sre/runbooks/chat.md
cat /opt/sre/runbooks/chat.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/chat.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR206`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
