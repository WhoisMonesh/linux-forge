```bash
grep -n 'LEGACY_DRIFT_SR229' /opt/sre/runbooks/git.md
sed -i 's|LEGACY_DRIFT_SR229|Runbook: git|g' /opt/sre/runbooks/git.md
cat /opt/sre/runbooks/git.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/git.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR229`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
