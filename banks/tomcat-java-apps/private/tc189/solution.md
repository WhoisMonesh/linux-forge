```bash
mkdir -p /opt/tomcat-blog/conf
cat <<'EOF' > /opt/tomcat-blog/conf/tomcat-users.xml
<tomcat-users>
  <role rolename="manager-script"/>
  <user username="deploy-blog" password="CHANGE_ME" roles="manager-script"/>
</tomcat-users>
EOF
chmod 0600 /opt/tomcat-blog/conf/tomcat-users.xml
```
