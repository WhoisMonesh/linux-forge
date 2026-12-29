**Where to look:** Check `/etc/ssh/sshd_config.d/99-hardening.conf`, `/etc/sudoers.d/ops-ci`, and `ufw status`.

---

**How to inspect:** Run `cat /etc/ssh/sshd_config.d/99-hardening.conf`, `stat /etc/sudoers.d/ops-ci`, and `ufw status`.

---

**Fix strategy:** Disable root & password SSH login, tighten sudoers drop-in to `0440`, and allow `22/tcp` before enabling `ufw`.
