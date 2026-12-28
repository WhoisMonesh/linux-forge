```bash
grep -n 'legacy-se009.invalid' /opt/mesh/istio/vs-bak.yaml
sed -i 's|legacy-se009.invalid|bak.svc.cluster.local|g' /opt/mesh/istio/vs-bak.yaml
cat /opt/mesh/istio/vs-bak.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-bak.yaml` contained a drifted/misconfigured value (`legacy-se009.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
