# Tomcat JVM Heap & G1GC Tuning (2048m) for auth

Create executable `/opt/tomcat-auth/bin/setenv.sh` configuring `-Xms2048m -Xmx2048m -XX:+UseG1GC`.
