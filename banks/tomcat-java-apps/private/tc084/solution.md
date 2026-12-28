```bash
grep -n 'LEGACY_DRIFT_TC084' /opt/tomcat-erp/bin/setenv.sh
sed -i 's|LEGACY_DRIFT_TC084|-Xmx2304m|g' /opt/tomcat-erp/bin/setenv.sh
chmod +x /opt/tomcat-erp/bin/setenv.sh
ls -l /opt/tomcat-erp/bin/setenv.sh && head -n 25 /opt/tomcat-erp/bin/setenv.sh
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-erp/bin/setenv.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC084`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
