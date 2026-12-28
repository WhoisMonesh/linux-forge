# Fix Tomcat Insufficient 64m Heap OOM (identity)

Production incident on **`identity`**: `/opt/tomcat-fix-identity/bin/setenv.sh` contains a misconfiguration (`-Xmx64m`). Diagnose and repair it to `CATALINA_OPTS="-Xmx1024m"`.
