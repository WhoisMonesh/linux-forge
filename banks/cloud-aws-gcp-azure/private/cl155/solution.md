```bash
grep -n 'LEGACY_DRIFT_CL155' /opt/cloud/gcp/iam/horizon.yaml
sed -i 's|LEGACY_DRIFT_CL155|serviceAccount:horizon@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/horizon.yaml
cat /opt/cloud/gcp/iam/horizon.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/horizon.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL155`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
