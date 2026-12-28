```bash
grep -n 'LEGACY_DRIFT_CL291' /opt/cloud/cloud-init/nexus.yaml
sed -i 's|LEGACY_DRIFT_CL291|hostname: nexus-node|g' /opt/cloud/cloud-init/nexus.yaml
cat /opt/cloud/cloud-init/nexus.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/nexus.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL291`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
