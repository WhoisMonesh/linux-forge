```bash
grep -n 'LEGACY_DRIFT_CL173' /opt/cloud/gcp/iam/node.yaml
sed -i 's|LEGACY_DRIFT_CL173|serviceAccount:node@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/node.yaml
cat /opt/cloud/gcp/iam/node.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/node.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL173`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
