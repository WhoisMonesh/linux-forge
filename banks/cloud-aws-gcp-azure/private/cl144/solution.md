```bash
grep -n 'LEGACY_DRIFT_CL144' /opt/cloud/gcp/iam/ember.yaml
sed -i 's|LEGACY_DRIFT_CL144|serviceAccount:ember@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/ember.yaml
cat /opt/cloud/gcp/iam/ember.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/ember.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL144`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
