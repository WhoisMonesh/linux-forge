```bash
grep -n 'LEGACY_DRIFT_CL178' /opt/cloud/gcp/iam/origin.yaml
sed -i 's|LEGACY_DRIFT_CL178|serviceAccount:origin@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/origin.yaml
cat /opt/cloud/gcp/iam/origin.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/origin.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL178`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
