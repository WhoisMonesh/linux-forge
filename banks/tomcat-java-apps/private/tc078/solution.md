```bash
grep -n 'LEGACY_DRIFT_TC078' /opt/tomcat-crm/bin/setenv.sh
sed -i 's|LEGACY_DRIFT_TC078|-Xmx768m|g' /opt/tomcat-crm/bin/setenv.sh
chmod +x /opt/tomcat-crm/bin/setenv.sh
ls -l /opt/tomcat-crm/bin/setenv.sh && head -n 25 /opt/tomcat-crm/bin/setenv.sh
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-crm/bin/setenv.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC078`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
