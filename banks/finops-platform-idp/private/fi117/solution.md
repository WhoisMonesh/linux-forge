```bash
grep -n 'LEGACY_DRIFT_FI117' /opt/idp/crossplane/job.yaml
sed -i 's|LEGACY_DRIFT_FI117|name: job-db|g' /opt/idp/crossplane/job.yaml
cat /opt/idp/crossplane/job.yaml
```

**Root cause & fix:** The pre-staged file `/opt/idp/crossplane/job.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_FI117`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
