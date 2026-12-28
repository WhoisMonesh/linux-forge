```bash
sed -i 's|wrong-label|acct|g' /opt/k8s-fix/svc-acct.yaml
cat /opt/k8s-fix/svc-acct.yaml
```

**Why:** Replacing `wrong-label` with `acct` restores valid configuration (`app: acct`) without duplicating keys or corrupting the file.
