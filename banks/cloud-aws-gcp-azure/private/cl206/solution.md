```bash
grep -n 'temp-lifecycle-rule' /opt/cloud/azure/fiber.bicep
sed -i 's|temp-lifecycle-rule|stgfiberlf|g' /opt/cloud/azure/fiber.bicep
cat /opt/cloud/azure/fiber.bicep
```

**Root cause & fix:** The pre-staged file `/opt/cloud/azure/fiber.bicep` contained a drifted/misconfigured value (`temp-lifecycle-rule`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
