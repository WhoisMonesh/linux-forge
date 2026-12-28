```bash
grep -n 'LEGACY_DRIFT_CL126' /opt/cloud/gcp/iam/zeta.yaml
sed -i 's|LEGACY_DRIFT_CL126|serviceAccount:zeta@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/zeta.yaml
cat /opt/cloud/gcp/iam/zeta.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/zeta.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL126`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
