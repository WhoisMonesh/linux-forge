```bash
grep -n 'LEGACY_DRIFT_CL266' /opt/cloud/cloud-init/fiber.yaml
sed -i 's|LEGACY_DRIFT_CL266|hostname: fiber-node|g' /opt/cloud/cloud-init/fiber.yaml
cat /opt/cloud/cloud-init/fiber.yaml
```

**Root cause & fix:** The pre-staged file `/opt/cloud/cloud-init/fiber.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL266`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
