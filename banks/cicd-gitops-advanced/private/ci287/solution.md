```bash
grep -n 'legacy_runner_stage' /opt/gitops/trivy/meadow.yaml
sed -i 's|legacy_runner_stage|scan target: meadow|g' /opt/gitops/trivy/meadow.yaml
cat /opt/gitops/trivy/meadow.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/meadow.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
