```bash
grep -n 'LEGACY_DRIFT_CL169' /opt/cloud/gcp/iam/mesh.yaml
sed -i 's|LEGACY_DRIFT_CL169|serviceAccount:mesh@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/mesh.yaml
cat /opt/cloud/gcp/iam/mesh.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/mesh.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL169`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
