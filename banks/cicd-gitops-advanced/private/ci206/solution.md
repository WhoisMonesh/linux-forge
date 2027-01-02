```bash
grep -n 'legacy_runner_stage' /opt/gitops/flux/fiber.yaml
sed -i 's|legacy_runner_stage|name: fiber|g' /opt/gitops/flux/fiber.yaml
cat /opt/gitops/flux/fiber.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/fiber.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
