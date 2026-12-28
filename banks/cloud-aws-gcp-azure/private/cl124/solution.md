```bash
grep -n 'LEGACY_DRIFT_CL124' /opt/cloud/gcp/iam/delta.yaml
sed -i 's|LEGACY_DRIFT_CL124|serviceAccount:delta@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/delta.yaml
cat /opt/cloud/gcp/iam/delta.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/delta.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL124`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
