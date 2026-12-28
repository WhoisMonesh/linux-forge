```bash
grep -n 'LEGACY_DRIFT_CI146' /opt/gitops/argocd/fiber.yaml
sed -i 's|LEGACY_DRIFT_CI146|name: fiber|g' /opt/gitops/argocd/fiber.yaml
cat /opt/gitops/argocd/fiber.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/fiber.yaml` contained a drifted/misconfigured value (`LEGACY_DRIFT_CI146`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
