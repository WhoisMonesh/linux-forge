```bash
grep -n 'LEGACY_DRIFT_CL160' /opt/cloud/gcp/iam/kite.yaml
sed -i 's|LEGACY_DRIFT_CL160|serviceAccount:kite@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/kite.yaml
cat /opt/cloud/gcp/iam/kite.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/kite.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL160`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
