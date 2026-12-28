```bash
grep -n 'LEGACY_DRIFT_CL147' /opt/cloud/gcp/iam/flare.yaml
sed -i 's|LEGACY_DRIFT_CL147|serviceAccount:flare@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/flare.yaml
cat /opt/cloud/gcp/iam/flare.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/flare.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL147`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
