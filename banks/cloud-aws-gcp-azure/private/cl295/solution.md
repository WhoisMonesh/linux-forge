```bash
grep -n 'LEGACY_DRIFT_CL295' /opt/cloud/cloud-init/oasis.yaml
sed -i 's|LEGACY_DRIFT_CL295|hostname: oasis-node|g' /opt/cloud/cloud-init/oasis.yaml
cat /opt/cloud/cloud-init/oasis.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/oasis.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL295`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
