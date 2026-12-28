```bash
grep -n 'LEGACY_DRIFT_SR179' /opt/sre/budgets/job.yaml
sed -i 's|LEGACY_DRIFT_SR179|service: job|g' /opt/sre/budgets/job.yaml
cat /opt/sre/budgets/job.yaml
```

**Root cause & fix:** The pre-staged file `/opt/sre/budgets/job.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SR179`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
