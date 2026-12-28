```bash
mkdir -p /opt/tomcat-links/conf
cat <<'EOF' > /opt/tomcat-links/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-links" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-links/conf/tomcat-users.xml
```
