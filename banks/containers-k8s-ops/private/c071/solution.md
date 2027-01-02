```bash
grep -n 'probes_unconfigured' /opt/k8s/job-db-migrate.yaml
sed -i 's|probes_unconfigured|kind: Job|g' /opt/k8s/job-db-migrate.yaml
cat /opt/k8s/job-db-migrate.yaml
```

**Root cause & fix:** The pre-staged file `/opt/k8s/job-db-migrate.yaml` contained a drifted/misconfigured value (`probes_unconfigured`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
