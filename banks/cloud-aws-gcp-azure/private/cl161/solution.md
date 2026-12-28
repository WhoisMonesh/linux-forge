```bash
grep -n 'LEGACY_DRIFT_CL161' /opt/cloud/gcp/iam/lantern.yaml
sed -i 's|LEGACY_DRIFT_CL161|serviceAccount:lantern@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/lantern.yaml
cat /opt/cloud/gcp/iam/lantern.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/lantern.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL161`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
