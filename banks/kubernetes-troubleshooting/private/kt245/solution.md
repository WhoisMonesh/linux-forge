```bash
sed -i 's|wrong-label|mail|g' /opt/k8s-fix/svc-mail.yaml
cat /opt/k8s-fix/svc-mail.yaml
```

**Why:** Replacing `wrong-label` with `mail` restores valid configuration (`app: mail`) without duplicating keys or corrupting the file.
