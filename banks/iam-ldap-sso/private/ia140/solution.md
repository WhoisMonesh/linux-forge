```bash
grep -n 'legacy_group_ia140' /etc/sssd/conf.d/calc.conf
sed -i 's|legacy_group_ia140|[domain/calc.internal]|g' /etc/sssd/conf.d/calc.conf
chmod 0600 /etc/sssd/conf.d/calc.conf
cat /etc/sssd/conf.d/calc.conf
```

**Root cause & fix:** The pre-staged file `/etc/sssd/conf.d/calc.conf` contained a drifted/misconfigured value (`legacy_group_ia140`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Tightening permissions to `0600` satisfies least-privilege policy.
