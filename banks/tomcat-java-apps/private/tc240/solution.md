```bash
mkdir -p /opt/tomcat-partner/conf
cat <<'EOF' > /opt/tomcat-partner/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-partner" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-partner/conf/tomcat-users.xml
```
