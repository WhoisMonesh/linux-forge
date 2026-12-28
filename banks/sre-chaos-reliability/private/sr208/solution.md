```bash
grep -n 'LEGACY_DRIFT_SR208' /opt/sre/runbooks/cli.md
sed -i 's|LEGACY_DRIFT_SR208|Runbook: cli|g' /opt/sre/runbooks/cli.md
cat /opt/sre/runbooks/cli.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/cli.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR208`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
