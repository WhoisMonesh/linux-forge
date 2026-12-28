```bash
grep -n 'LEGACY_DRIFT_FI303' /opt/idp/finops/job.yaml
sed -i 's|LEGACY_DRIFT_FI303|team: job|g' /opt/idp/finops/job.yaml
cat /opt/idp/finops/job.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/finops/job.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI303`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
