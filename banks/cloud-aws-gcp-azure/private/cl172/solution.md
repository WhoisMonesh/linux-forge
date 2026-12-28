```bash
grep -n 'LEGACY_DRIFT_CL172' /opt/cloud/gcp/iam/nimbus.yaml
sed -i 's|LEGACY_DRIFT_CL172|serviceAccount:nimbus@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/nimbus.yaml
cat /opt/cloud/gcp/iam/nimbus.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/nimbus.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL172`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
