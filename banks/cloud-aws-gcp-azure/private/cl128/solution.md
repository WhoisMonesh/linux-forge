```bash
grep -n 'LEGACY_DRIFT_CL128' /opt/cloud/gcp/iam/omega.yaml
sed -i 's|LEGACY_DRIFT_CL128|serviceAccount:omega@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/omega.yaml
cat /opt/cloud/gcp/iam/omega.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/omega.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL128`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
