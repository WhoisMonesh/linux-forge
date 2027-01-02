```bash
grep -n 'legacy_runner_stage' /opt/gitops/flux/comet.yaml
sed -i 's|legacy_runner_stage|name: comet|g' /opt/gitops/flux/comet.yaml
cat /opt/gitops/flux/comet.yaml
```

**Root cause & fix:** The pre-staged file `/opt/gitops/flux/comet.yaml` contained a drifted/misconfigured value (`legacy_runner_stage`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
