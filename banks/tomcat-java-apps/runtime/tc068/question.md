# Tomcat JVM Heap & G1GC Tuning (2304m) for billing

Create executable `/opt/tomcat-billing/bin/setenv.sh` configuring `-Xms2304m -Xmx2304m -XX:+UseG1GC`.
