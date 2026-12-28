```bash
mkdir -p /opt/tomcat-grpc/conf
cat <<'EOF' > /opt/tomcat-grpc/conf/context.xml
<Context>
  <Resource name="jdbc/grpcDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/grpc" />
</Context>
EOF
```
