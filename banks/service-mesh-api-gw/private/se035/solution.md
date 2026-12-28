```bash
grep -n 'legacy-se035.invalid' /opt/mesh/istio/vs-fed.yaml
sed -i 's|legacy-se035.invalid|fed.svc.cluster.local|g' /opt/mesh/istio/vs-fed.yaml
cat /opt/mesh/istio/vs-fed.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-fed.yaml` contained a drifted/misconfigured value (`legacy-se035.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
