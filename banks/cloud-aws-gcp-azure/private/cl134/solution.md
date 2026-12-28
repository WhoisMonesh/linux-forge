```bash
grep -n 'LEGACY_DRIFT_CL134' /opt/cloud/gcp/iam/cedar.yaml
sed -i 's|LEGACY_DRIFT_CL134|serviceAccount:cedar@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/cedar.yaml
cat /opt/cloud/gcp/iam/cedar.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/cedar.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL134`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
