```bash
grep -n 'legacy_runner_stage' /opt/gitops/trivy/atlas.yaml
sed -i 's|legacy_runner_stage|scan target: atlas|g' /opt/gitops/trivy/atlas.yaml
cat /opt/gitops/trivy/atlas.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/trivy/atlas.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
