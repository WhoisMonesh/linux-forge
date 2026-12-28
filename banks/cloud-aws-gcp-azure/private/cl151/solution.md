```bash
grep -n 'LEGACY_DRIFT_CL151' /opt/cloud/gcp/iam/glide.yaml
sed -i 's|LEGACY_DRIFT_CL151|serviceAccount:glide@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/glide.yaml
cat /opt/cloud/gcp/iam/glide.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/glide.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL151`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
