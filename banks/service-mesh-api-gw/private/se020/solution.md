```bash
grep -n 'legacy-se020.invalid' /opt/mesh/istio/vs-chat.yaml
sed -i 's|legacy-se020.invalid|chat.svc.cluster.local|g' /opt/mesh/istio/vs-chat.yaml
cat /opt/mesh/istio/vs-chat.yaml
```

**Root cause & fix:** The pre-staged file `/opt/mesh/istio/vs-chat.yaml` contained a drifted/misconfigured value (`legacy-se020.invalid`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
