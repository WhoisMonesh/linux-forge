```bash
grep -n 'LEGACY_DRIFT_CL261' /opt/cloud/cloud-init/drift.yaml
sed -i 's|LEGACY_DRIFT_CL261|hostname: drift-node|g' /opt/cloud/cloud-init/drift.yaml
cat /opt/cloud/cloud-init/drift.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/drift.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL261`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
