```bash
grep -n 'LEGACY_DRIFT_CL163' /opt/cloud/gcp/iam/legacy.yaml
sed -i 's|LEGACY_DRIFT_CL163|serviceAccount:legacy@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/legacy.yaml
cat /opt/cloud/gcp/iam/legacy.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/legacy.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL163`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
