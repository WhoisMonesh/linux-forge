# Fix Tomcat Insufficient 64m Heap OOM (checkout)

Production incident on **`checkout`**: `/opt/tomcat-fix-checkout/bin/setenv.sh` contains a misconfiguration (`-Xmx64m`). Diagnose and repair it to `CATALINA_OPTS="-Xmx1024m"`.
