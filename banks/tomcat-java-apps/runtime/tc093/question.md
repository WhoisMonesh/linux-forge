# Tomcat JVM Heap & G1GC Tuning (512m) for fraud

Create executable `/opt/tomcat-fraud/bin/setenv.sh` configuring `-Xms512m -Xmx512m -XX:+UseG1GC`.
