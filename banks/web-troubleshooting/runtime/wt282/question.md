# Fix Tomcat Insufficient 64m Heap OOM (admin)

Production incident on **`admin`**: `/opt/tomcat-fix-admin/bin/setenv.sh` contains a misconfiguration (`-Xmx64m`). Diagnose and repair it to `CATALINA_OPTS="-Xmx1024m"`.
