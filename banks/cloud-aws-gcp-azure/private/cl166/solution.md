```bash
grep -n 'LEGACY_DRIFT_CL166' /opt/cloud/gcp/iam/matrix.yaml
sed -i 's|LEGACY_DRIFT_CL166|serviceAccount:matrix@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/matrix.yaml
cat /opt/cloud/gcp/iam/matrix.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/matrix.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL166`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
