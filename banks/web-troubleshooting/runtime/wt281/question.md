# Fix Tomcat Insufficient 64m Heap OOM (accounts)

Production incident on **`accounts`**: `/opt/tomcat-fix-accounts/bin/setenv.sh` contains a misconfiguration (`-Xmx64m`). Diagnose and repair it to `CATALINA_OPTS="-Xmx1024m"`.
