```bash
grep -n 'legacy-se048.invalid' /opt/mesh/istio/vs-hook.yaml
sed -i 's|legacy-se048.invalid|hook.svc.cluster.local|g' /opt/mesh/istio/vs-hook.yaml
cat /opt/mesh/istio/vs-hook.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-hook.yaml` contained a drifted/misconfigured value (`legacy-se048.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
