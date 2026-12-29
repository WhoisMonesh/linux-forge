```bash
grep -n '-Xmx128m' /opt/tomcat-checkout/bin/setenv.sh
sed -i 's|-Xmx128m|-Xmx2048m|g' /opt/tomcat-checkout/bin/setenv.sh
chmod +x /opt/tomcat-checkout/bin/setenv.sh
ls -l /opt/tomcat-checkout/bin/setenv.sh && head -n 25 /opt/tomcat-checkout/bin/setenv.sh
```

**Root cause & fix:** The pre-staged file `/opt/tomcat-checkout/bin/setenv.sh` contained a drifted/misconfigured value (`-Xmx128m`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file. Adding `+x` restores execution permission.
