```bash
grep -n 'LEGACY_DRIFT_CL130' /opt/cloud/gcp/iam/atlas.yaml
sed -i 's|LEGACY_DRIFT_CL130|serviceAccount:atlas@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/atlas.yaml
cat /opt/cloud/gcp/iam/atlas.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/atlas.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL130`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
