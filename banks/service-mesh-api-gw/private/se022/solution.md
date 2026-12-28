```bash
grep -n 'legacy-se022.invalid' /opt/mesh/istio/vs-cli.yaml
sed -i 's|legacy-se022.invalid|cli.svc.cluster.local|g' /opt/mesh/istio/vs-cli.yaml
cat /opt/mesh/istio/vs-cli.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-cli.yaml` contained a drifted/misconfigured value (`legacy-se022.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
