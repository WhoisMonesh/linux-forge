```bash
grep -n 'LEGACY_DRIFT_CL132' /opt/cloud/gcp/iam/bridge.yaml
sed -i 's|LEGACY_DRIFT_CL132|serviceAccount:bridge@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/bridge.yaml
cat /opt/cloud/gcp/iam/bridge.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/bridge.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL132`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
