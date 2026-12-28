```bash
grep -n 'LEGACY_DRIFT_CL131' /opt/cloud/gcp/iam/beacon.yaml
sed -i 's|LEGACY_DRIFT_CL131|serviceAccount:beacon@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/beacon.yaml
cat /opt/cloud/gcp/iam/beacon.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/beacon.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL131`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
