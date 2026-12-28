```bash
mkdir -p /opt/tomcat-partner/conf
cat <<'EOF' > /opt/tomcat-partner/conf/context.xml
<Context>
  <Resource name="jdbc/partnerDS" auth="Container" type="javax.sql.DataSource" maxTotal="50" maxIdle="10" url="jdbc:postgresql://db.internal:5432/partner" />
</Context>
EOF
```
