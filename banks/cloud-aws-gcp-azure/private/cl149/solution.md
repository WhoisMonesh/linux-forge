```bash
grep -n 'LEGACY_DRIFT_CL149' /opt/cloud/gcp/iam/frost.yaml
sed -i 's|LEGACY_DRIFT_CL149|serviceAccount:frost@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/frost.yaml
cat /opt/cloud/gcp/iam/frost.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/frost.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL149`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
