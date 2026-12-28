```bash
grep -n 'LEGACY_DRIFT_CL170' /opt/cloud/gcp/iam/meteor.yaml
sed -i 's|LEGACY_DRIFT_CL170|serviceAccount:meteor@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/meteor.yaml
cat /opt/cloud/gcp/iam/meteor.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/meteor.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL170`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
