```bash
grep -n 'LEGACY_DRIFT_CL165' /opt/cloud/gcp/iam/lunar.yaml
sed -i 's|LEGACY_DRIFT_CL165|serviceAccount:lunar@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/lunar.yaml
cat /opt/cloud/gcp/iam/lunar.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/lunar.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL165`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
