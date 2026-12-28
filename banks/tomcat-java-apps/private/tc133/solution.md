```bash
mkdir -p /opt/tomcat-cdn/conf
cat <<'EOF' > /opt/tomcat-cdn/conf/context.xml
<Context>
  <Resource name="jdbc/cdnDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/cdn" />
</Context>
EOF
```
