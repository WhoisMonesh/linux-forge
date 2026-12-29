**Where to look:** Inspect `/etc/vault.d/vault.json` and its permissions.

---

**How to inspect:** Run `cat /etc/vault.d/vault.json` and `stat /etc/vault.d/vault.json`.

---

**Fix strategy:** Flip `tls_disable` to `false`, `ui` to `true`, and run `chmod 0640 /etc/vault.d/vault.json`.
