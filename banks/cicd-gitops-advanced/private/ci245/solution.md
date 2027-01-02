```bash
grep -n 'legacy_runner_stage' /opt/gitops/trivy/epsilon.yaml
sed -i 's|legacy_runner_stage|scan target: epsilon|g' /opt/gitops/trivy/epsilon.yaml
cat /opt/gitops/trivy/epsilon.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/epsilon.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
