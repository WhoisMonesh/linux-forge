```bash
grep -n 'legacy-se024.invalid' /opt/mesh/istio/vs-core.yaml
sed -i 's|legacy-se024.invalid|core.svc.cluster.local|g' /opt/mesh/istio/vs-core.yaml
cat /opt/mesh/istio/vs-core.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-core.yaml` contained a drifted/misconfigured value (`legacy-se024.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
