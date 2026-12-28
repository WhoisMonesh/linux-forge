```bash
grep -n 'LEGACY_DRIFT_CL138' /opt/cloud/gcp/iam/comet.yaml
sed -i 's|LEGACY_DRIFT_CL138|serviceAccount:comet@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/comet.yaml
cat /opt/cloud/gcp/iam/comet.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/comet.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL138`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
