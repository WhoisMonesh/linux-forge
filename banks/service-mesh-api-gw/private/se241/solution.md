```bash
grep -n 'LEGACY_DRIFT_SE241' /etc/kong/routes/job.yaml
sed -i 's|LEGACY_DRIFT_SE241|name: job-svc|g' /etc/kong/routes/job.yaml
cat /etc/kong/routes/job.yaml
```

**Root cause & fix:** The pre-staged file `/etc/kong/routes/job.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_SE241`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
