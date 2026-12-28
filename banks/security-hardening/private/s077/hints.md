Create `/etc/audit/rules.d/shadow.rules` with the required content (ensure parent directories exist).

---

Verify the file includes `-w /etc/shadow -p wa -k shadow`.
