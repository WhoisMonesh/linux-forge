```bash
grep -n 'LEGACY_DRIFT_CL136' /opt/cloud/gcp/iam/cloud.yaml
sed -i 's|LEGACY_DRIFT_CL136|serviceAccount:cloud@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/cloud.yaml
cat /opt/cloud/gcp/iam/cloud.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/cloud.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL136`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
