```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-chat.yaml
sed -i 's|wrong-label|chat|g' /opt/k8s-fix/svc-chat.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `chat` restores valid configuration (`app: chat`) without duplicating keys or corrupting the file.
