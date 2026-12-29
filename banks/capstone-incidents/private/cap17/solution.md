```bash
sed -i 's|"tls_disable": true|"tls_disable": false|g' /etc/vault.d/vault.json
sed -i 's|"ui": false|"ui": true|g' /etc/vault.d/vault.json
chmod 0640 /etc/vault.d/vault.json
```

**Root cause & fix:** Vault listened in plaintext (`tls_disable: true`), disabled the UI, and had world-writable config permissions.
