```bash
grep -n 'LEGACY_DRIFT_CL296' /opt/cloud/cloud-init/onyx.yaml
sed -i 's|LEGACY_DRIFT_CL296|hostname: onyx-node|g' /opt/cloud/cloud-init/onyx.yaml
cat /opt/cloud/cloud-init/onyx.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/onyx.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL296`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
