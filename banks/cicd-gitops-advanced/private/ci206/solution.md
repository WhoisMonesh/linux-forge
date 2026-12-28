```bash
grep -n 'LEGACY_DRIFT_CI206' /opt/gitops/flux/fiber.yaml
sed -i 's|LEGACY_DRIFT_CI206|name: fiber|g' /opt/gitops/flux/fiber.yaml
cat /opt/gitops/flux/fiber.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/fiber.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI206`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
