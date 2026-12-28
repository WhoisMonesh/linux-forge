```bash
grep -n 'LEGACY_DRIFT_CL242' /opt/cloud/cloud-init/beta.yaml
sed -i 's|LEGACY_DRIFT_CL242|hostname: beta-node|g' /opt/cloud/cloud-init/beta.yaml
cat /opt/cloud/cloud-init/beta.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/beta.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL242`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
