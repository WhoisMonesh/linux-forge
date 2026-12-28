```bash
grep -n 'LEGACY_DRIFT_TC068' /opt/tomcat-billing/bin/setenv.sh
sed -i 's|LEGACY_DRIFT_TC068|-Xmx2304m|g' /opt/tomcat-billing/bin/setenv.sh
chmod +x /opt/tomcat-billing/bin/setenv.sh
ls -l /opt/tomcat-billing/bin/setenv.sh && head -n 25 /opt/tomcat-billing/bin/setenv.sh
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-billing/bin/setenv.sh` contained a drifted/misconfigured value (`LEGACY_DRIFT_TC068`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
