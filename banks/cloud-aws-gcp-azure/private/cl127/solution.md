```bash
grep -n 'LEGACY_DRIFT_CL127' /opt/cloud/gcp/iam/theta.yaml
sed -i 's|LEGACY_DRIFT_CL127|serviceAccount:theta@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/theta.yaml
cat /opt/cloud/gcp/iam/theta.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/theta.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL127`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
