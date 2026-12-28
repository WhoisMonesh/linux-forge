# Tomcat JVM Heap & G1GC Tuning (768m) for oauth

Create executable `/opt/tomcat-oauth/bin/setenv.sh` configuring `-Xms768m -Xmx768m -XX:+UseG1GC`.
