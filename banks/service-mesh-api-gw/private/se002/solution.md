```bash
grep -n 'legacy-se002.invalid' /opt/mesh/istio/vs-adm.yaml
sed -i 's|legacy-se002.invalid|adm.svc.cluster.local|g' /opt/mesh/istio/vs-adm.yaml
cat /opt/mesh/istio/vs-adm.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-adm.yaml` contained a drifted/misconfigured value (`legacy-se002.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
