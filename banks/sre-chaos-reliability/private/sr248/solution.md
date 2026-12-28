```bash
grep -n 'LEGACY_DRIFT_SR248' /opt/sre/runbooks/meta.md
sed -i 's|LEGACY_DRIFT_SR248|Runbook: meta|g' /opt/sre/runbooks/meta.md
cat /opt/sre/runbooks/meta.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/meta.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR248`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
