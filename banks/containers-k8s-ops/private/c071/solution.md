```bash
grep -n 'LEGACY_DRIFT_C071' /opt/k8s/job-db-migrate.yaml
sed -i 's|LEGACY_DRIFT_C071|kind: Job|g' /opt/k8s/job-db-migrate.yaml
cat /opt/k8s/job-db-migrate.yaml
```

**Root cause & fix:** The pre-staged file `/opt/k8s/job-db-migrate.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_C071`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
