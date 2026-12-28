# Fix Tomcat Insufficient 64m Heap OOM (email)

Production incident on **`email`**: `/opt/tomcat-fix-email/bin/setenv.sh` contains a misconfiguration (`-Xmx64m`). Diagnose and repair it to `CATALINA_OPTS="-Xmx1024m"`.
