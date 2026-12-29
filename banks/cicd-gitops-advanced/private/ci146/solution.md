```bash
grep -n 'deprecated_ci_target' /opt/gitops/argocd/fiber.yaml
sed -i 's|deprecated_ci_target|name: fiber|g' /opt/gitops/argocd/fiber.yaml
cat /opt/gitops/argocd/fiber.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/argocd/fiber.yaml` contained a drifted/misconfigured value (`deprecated_ci_target`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
