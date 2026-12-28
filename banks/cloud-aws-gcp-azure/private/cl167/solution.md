```bash
grep -n 'LEGACY_DRIFT_CL167' /opt/cloud/gcp/iam/meadow.yaml
sed -i 's|LEGACY_DRIFT_CL167|serviceAccount:meadow@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/meadow.yaml
cat /opt/cloud/gcp/iam/meadow.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/meadow.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL167`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
