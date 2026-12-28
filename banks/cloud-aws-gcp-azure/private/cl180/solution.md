```bash
grep -n 'LEGACY_DRIFT_CL180' /opt/cloud/gcp/iam/peak.yaml
sed -i 's|LEGACY_DRIFT_CL180|serviceAccount:peak@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/peak.yaml
cat /opt/cloud/gcp/iam/peak.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/peak.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL180`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
