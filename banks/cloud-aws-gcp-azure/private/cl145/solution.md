```bash
grep -n 'LEGACY_DRIFT_CL145' /opt/cloud/gcp/iam/falcon.yaml
sed -i 's|LEGACY_DRIFT_CL145|serviceAccount:falcon@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/falcon.yaml
cat /opt/cloud/gcp/iam/falcon.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/falcon.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL145`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
