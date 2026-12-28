```bash
grep -n 'LEGACY_DRIFT_CL250' /opt/cloud/cloud-init/atlas.yaml
sed -i 's|LEGACY_DRIFT_CL250|hostname: atlas-node|g' /opt/cloud/cloud-init/atlas.yaml
cat /opt/cloud/cloud-init/atlas.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/atlas.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL250`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
