```bash
grep -n 'LEGACY_DRIFT_CL257' /opt/cloud/cloud-init/cobalt.yaml
sed -i 's|LEGACY_DRIFT_CL257|hostname: cobalt-node|g' /opt/cloud/cloud-init/cobalt.yaml
cat /opt/cloud/cloud-init/cobalt.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/cobalt.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL257`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
