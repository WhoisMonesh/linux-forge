```bash
grep -n 'LEGACY_DRIFT_CL139' /opt/cloud/gcp/iam/core.yaml
sed -i 's|LEGACY_DRIFT_CL139|serviceAccount:core@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/core.yaml
cat /opt/cloud/gcp/iam/core.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/core.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL139`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
