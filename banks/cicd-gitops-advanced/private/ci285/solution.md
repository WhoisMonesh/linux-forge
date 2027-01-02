```bash
grep -n 'legacy_runner_stage' /opt/gitops/trivy/lunar.yaml
sed -i 's|legacy_runner_stage|scan target: lunar|g' /opt/gitops/trivy/lunar.yaml
cat /opt/gitops/trivy/lunar.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/lunar.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
