# Tomcat JVM Heap & G1GC Tuning (1024m) for orders

Create executable `/opt/tomcat-orders/bin/setenv.sh` configuring `-Xms1024m -Xmx1024m -XX:+UseG1GC`.
