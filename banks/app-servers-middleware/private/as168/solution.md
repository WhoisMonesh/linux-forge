```bash
grep -n '19999' /etc/uwsgi/apps-available/billing.ini
sed -i 's|19999|8668|g' /etc/uwsgi/apps-available/billing.ini
cat /etc/uwsgi/apps-available/billing.ini
```

**Root cause & fix:** The pre-staged file `/etc/uwsgi/apps-available/billing.ini` contained a drifted/misconfigured value (`19999`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
