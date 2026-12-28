```bash
grep -n 'LEGACY_DRIFT_CL206' /opt/cloud/azure/fiber.bicep
sed -i 's|LEGACY_DRIFT_CL206|stgfiberlf|g' /opt/cloud/azure/fiber.bicep
cat /opt/cloud/azure/fiber.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/fiber.bicep` contained a drifted/misconfigured value (`LEGACY_DRIFT_CL206`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
