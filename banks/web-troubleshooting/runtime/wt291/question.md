# Fix Tomcat Insufficient 64m Heap OOM (cart)

Production incident on **`cart`**: `/opt/tomcat-fix-cart/bin/setenv.sh` contains a misconfiguration (`-Xmx64m`). Diagnose and repair it to `CATALINA_OPTS="-Xmx1024m"`.
