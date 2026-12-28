```bash
mkdir -p /opt/tomcat-ingest/conf
cat <<'EOF' > /opt/tomcat-ingest/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-ingest" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-ingest/conf/tomcat-users.xml
```
