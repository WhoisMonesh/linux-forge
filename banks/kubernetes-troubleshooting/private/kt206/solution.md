```bash
sed -i 's|wrong-label|chat|g' /opt/k8s-fix/svc-chat.yaml
cat /opt/k8s-fix/svc-chat.yaml
```

**Why:** Replacing `wrong-label` with `chat` restores valid configuration (`app: chat`) without duplicating keys or corrupting the file.
