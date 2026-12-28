```bash
grep -n 'LEGACY_DRIFT_CL133' /opt/cloud/gcp/iam/carbon.yaml
sed -i 's|LEGACY_DRIFT_CL133|serviceAccount:carbon@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/carbon.yaml
cat /opt/cloud/gcp/iam/carbon.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/carbon.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL133`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
