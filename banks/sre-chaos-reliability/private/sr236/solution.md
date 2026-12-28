```bash
grep -n 'LEGACY_DRIFT_SR236' /opt/sre/runbooks/iam.md
sed -i 's|LEGACY_DRIFT_SR236|Runbook: iam|g' /opt/sre/runbooks/iam.md
cat /opt/sre/runbooks/iam.md
```

**Root cause & fix:** The pre-staged file `/opt/sre/runbooks/iam.md` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR236`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
