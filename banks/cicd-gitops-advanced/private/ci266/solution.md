```bash
grep -n 'LEGACY_DRIFT_CI266' /opt/gitops/trivy/fiber.yaml
sed -i 's|LEGACY_DRIFT_CI266|scan target: fiber|g' /opt/gitops/trivy/fiber.yaml
cat /opt/gitops/trivy/fiber.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/fiber.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI266`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
