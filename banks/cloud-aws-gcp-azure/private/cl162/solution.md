```bash
grep -n 'LEGACY_DRIFT_CL162' /opt/cloud/gcp/iam/lattice.yaml
sed -i 's|LEGACY_DRIFT_CL162|serviceAccount:lattice@prod-proj.iam.gserviceaccount.com|g' /opt/cloud/gcp/iam/lattice.yaml
cat /opt/cloud/gcp/iam/lattice.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/gcp/iam/lattice.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL162`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
