```bash
grep -n 'LEGACY_DRIFT_CL122' /opt/cloud/gcp/iam/beta.yaml
sed -i 's|LEGACY_DRIFT_CL122|serviceAccount:beta@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/beta.yaml
cat /opt/cloud/gcp/iam/beta.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/beta.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL122`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
