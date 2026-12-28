```bash
grep -n 'LEGACY_DRIFT_CL125' /opt/cloud/gcp/iam/epsilon.yaml
sed -i 's|LEGACY_DRIFT_CL125|serviceAccount:epsilon@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/epsilon.yaml
cat /opt/cloud/gcp/iam/epsilon.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/epsilon.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL125`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
