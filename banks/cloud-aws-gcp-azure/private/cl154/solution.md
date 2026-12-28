```bash
grep -n 'LEGACY_DRIFT_CL154' /opt/cloud/gcp/iam/helix.yaml
sed -i 's|LEGACY_DRIFT_CL154|serviceAccount:helix@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/helix.yaml
cat /opt/cloud/gcp/iam/helix.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/helix.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL154`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
