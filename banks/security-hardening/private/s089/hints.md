Create `/etc/audit/rules.d/systemd.rules` with the required content (ensure parent directories exist).

---

Verify the file includes `-w /etc/systemd/system/ -p wa -k units`.
