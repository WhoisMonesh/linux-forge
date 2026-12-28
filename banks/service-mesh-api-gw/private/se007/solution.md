```bash
grep -n 'legacy-se007.invalid' /opt/mesh/istio/vs-auth.yaml
sed -i 's|legacy-se007.invalid|auth.svc.cluster.local|g' /opt/mesh/istio/vs-auth.yaml
cat /opt/mesh/istio/vs-auth.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-auth.yaml` contained a drifted/misconfigured value (`legacy-se007.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
