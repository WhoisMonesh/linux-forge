```bash
mkdir -p /opt/tomcat-fraud/conf
cat <<'EOF' > /opt/tomcat-fraud/conf/context.xml
<Context>
  <Resource name="jdbc/fraudDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/fraud" />
</Context>
EOF
```
