```bash
grep -n 'LEGACY_DRIFT_CL143' /opt/cloud/gcp/iam/edge.yaml
sed -i 's|LEGACY_DRIFT_CL143|serviceAccount:edge@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/edge.yaml
cat /opt/cloud/gcp/iam/edge.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/edge.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL143`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
