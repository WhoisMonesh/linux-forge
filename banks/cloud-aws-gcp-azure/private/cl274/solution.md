```bash
grep -n 'LEGACY_DRIFT_CL274' /opt/cloud/cloud-init/helix.yaml
sed -i 's|LEGACY_DRIFT_CL274|hostname: helix-node|g' /opt/cloud/cloud-init/helix.yaml
cat /opt/cloud/cloud-init/helix.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/helix.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL274`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
