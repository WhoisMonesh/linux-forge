```bash
grep -n 'LEGACY_DRIFT_CL137' /opt/cloud/gcp/iam/cobalt.yaml
sed -i 's|LEGACY_DRIFT_CL137|serviceAccount:cobalt@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/cobalt.yaml
cat /opt/cloud/gcp/iam/cobalt.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/cobalt.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL137`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
