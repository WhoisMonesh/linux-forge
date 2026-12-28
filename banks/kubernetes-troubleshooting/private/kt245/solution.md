```bash
grep -n 'wrong-label' /opt/k8s-fix/svc-mail.yaml
sed -i 's|wrong-label|mail|g' /opt/k8s-fix/svc-mail.yaml
kubectl get pods -A
```

**Root cause & fix:** Replacing `wrong-label` with `mail` restores valid configuration (`app: mail`) without duplicating keys or corrupting the file.
