```bash
mkdir -p /opt/tomcat-assets/conf
cat <<'EOF' > /opt/tomcat-assets/conf/context.xml
<Context>
  <Resource name="jdbc/assetsDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/assets" />
</Context>
EOF
```
