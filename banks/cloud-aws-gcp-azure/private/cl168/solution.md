```bash
grep -n 'LEGACY_DRIFT_CL168' /opt/cloud/gcp/iam/mercury.yaml
sed -i 's|LEGACY_DRIFT_CL168|serviceAccount:mercury@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/mercury.yaml
cat /opt/cloud/gcp/iam/mercury.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/mercury.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL168`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
