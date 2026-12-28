```bash
grep -n 'legacy-se043.invalid' /opt/mesh/istio/vs-git.yaml
sed -i 's|legacy-se043.invalid|git.svc.cluster.local|g' /opt/mesh/istio/vs-git.yaml
cat /opt/mesh/istio/vs-git.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-git.yaml` contained a drifted/misconfigured value (`legacy-se043.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
