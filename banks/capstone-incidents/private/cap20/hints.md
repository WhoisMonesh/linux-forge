**Where to look:** Inspect `/opt/ci/hooks/pre-deploy.sh` and `/opt/ci/runner.ini`.

---

**How to inspect:** Run `ls -la /opt/ci/hooks/pre-deploy.sh` and `cat /opt/ci/runner.ini`.

---

**Fix strategy:** Run `chmod +x` on `pre-deploy.sh`, set `concurrent = 8`, and change `environment = sandbox` → `production`.
