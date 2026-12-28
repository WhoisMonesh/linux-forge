```bash
grep -n 'LEGACY_DRIFT_CL135' /opt/cloud/gcp/iam/cipher.yaml
sed -i 's|LEGACY_DRIFT_CL135|serviceAccount:cipher@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/cipher.yaml
cat /opt/cloud/gcp/iam/cipher.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/cipher.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL135`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
