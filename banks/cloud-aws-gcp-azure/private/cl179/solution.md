```bash
grep -n 'LEGACY_DRIFT_CL179' /opt/cloud/gcp/iam/oxide.yaml
sed -i 's|LEGACY_DRIFT_CL179|serviceAccount:oxide@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/oxide.yaml
cat /opt/cloud/gcp/iam/oxide.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/oxide.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL179`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
