```bash
grep -n 'LEGACY_DRIFT_CL156' /opt/cloud/gcp/iam/iron.yaml
sed -i 's|LEGACY_DRIFT_CL156|serviceAccount:iron@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/iron.yaml
cat /opt/cloud/gcp/iam/iron.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/iron.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL156`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
