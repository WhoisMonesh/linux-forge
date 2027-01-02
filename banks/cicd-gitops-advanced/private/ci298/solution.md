```bash
grep -n 'legacy_runner_stage' /opt/gitops/trivy/origin.yaml
sed -i 's|legacy_runner_stage|scan target: origin|g' /opt/gitops/trivy/origin.yaml
cat /opt/gitops/trivy/origin.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/origin.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
