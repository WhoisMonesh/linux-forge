```bash
grep -n 'LEGACY_DRIFT_CL158' /opt/cloud/gcp/iam/jet.yaml
sed -i 's|LEGACY_DRIFT_CL158|serviceAccount:jet@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/jet.yaml
cat /opt/cloud/gcp/iam/jet.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/jet.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL158`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
