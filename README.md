<p align="center">
  <img src="assets/banner.png" alt="linux-forge — All-in-One Linux, Middleware, DevOps & IaC Lab Simulator" width="100%" />
</p>

<h1 align="center">linux-forge</h1>

<p align="center">
  An all-in-one, completely independent Linux, Middleware, Apache, Tomcat, Web/App Server Troubleshooting, DevOps, DevSecOps, Data Ops, Platform/IDP, Ansible, Terraform, Cloud &amp; Kubernetes Lab Simulator — built from scratch with <strong>zero external Go dependencies</strong> and an <strong>isolated root Linux sandbox</strong> (no Docker required).
</p>

<p align="center">
  <img alt="Labs" src="https://img.shields.io/badge/labs-7%2C222%20unique-10b981?style=flat-square" />
  <img alt="Tracks" src="https://img.shields.io/badge/tracks-30-06b6d4?style=flat-square" />
  <img alt="Roadmaps" src="https://img.shields.io/badge/roadmaps-7-f59e0b?style=flat-square" />
  <img alt="Go stdlib" src="https://img.shields.io/badge/Go-zero%20external%20deps-00ADD8?style=flat-square&logo=go&logoColor=white" />
  <img alt="License" src="https://img.shields.io/badge/license-Apache--2.0-slate?style=flat-square" />
</p>

## Prerequisites (Auto-Installed by Scripts)

| Tool | Requirement | Purpose |
|---|---|---|
| **Git** | Required | Clone/update repository |
| **Go** | Required (`>= 1.24`) | Compile zero-dependency `lf-server` backend |
| **Node.js + npm** | Required (`>= 20`) | Build React + `xterm.js` web UI |
| **Python 3** | Recommended | Run `./lf validate` deep lab/uniqueness audit |
| **curl** | Required | Fetch installer & health checks |
| **Docker / OrbStack / Podman / Apple `container`** | **Optional** | **Not needed** for all 7,222 labs (built-in Root Sandbox runs natively). Only for optional `./lf docker-up` Ubuntu 24.04 node. |

## One-Command Install &amp; Launch

### macOS &amp; Linux (interactive: Built-in Sandbox / OrbStack / Docker Desktop / Apple `container`)
```bash
curl -fsSL https://raw.githubusercontent.com/WhoisMonesh/linux-forge/main/scripts/install.sh | bash -s -- --auto-up
```
*(Flags: `--auto-up`, `--runtime=sandbox|orbstack|docker|apple-container|skip`, `--ref=<tag>`, `--dry-run`, `--uninstall`, `--remove-runtime`)*

### Windows (PowerShell — interactive: Built-in Sandbox / Docker Desktop / Rancher / Podman)
```powershell
& ([scriptblock]::Create((irm https://raw.githubusercontent.com/WhoisMonesh/linux-forge/main/scripts/install.ps1))) -AutoUp
```
*(Flags: `-AutoUp`, `-Runtime sandbox|docker|rancher|podman|skip`, `-Ref <tag>`, `-DryRun`, `-Uninstall`, `-RemoveRuntime`)*

## Complete Cleanup / Uninstall

Removes `linux-forge`, CLI shims, `~/.linux-forge`, shell `PATH` entries, and optional Docker/OrbStack/Apple `container` runtimes:

### macOS &amp; Linux
```bash
curl -fsSL https://raw.githubusercontent.com/WhoisMonesh/linux-forge/main/scripts/uninstall.sh | bash
```
*(Flags: `-s -- --dry-run` · `-s -- --keep-runtime` · `-s -- --remove-runtime`)*

### Windows (PowerShell)
```powershell
irm https://raw.githubusercontent.com/WhoisMonesh/linux-forge/main/scripts/uninstall.ps1 | iex
```
*(Flags: `-DryRun` · `-KeepRuntime` · `-RemoveRuntime`)*

## 7,222 Completely Unique Labs Across 30 Tracks (Zero Duplicates)

| Track | Type | Labs | Focus |
|---|---|---:|---|
| `foundations-root` | hands-on | **102** | Root, users, `sudoers.d`, SGID/sticky, POSIX ACLs, `chattr +i`, symlinks, archives, CLI pipelines |
| `middleware-ops` | hands-on | **100** | Nginx reverse proxies, TLS/security headers, custom systemd units, journald caps, cron |
| `apache-httpd` | hands-on | **300** | Apache VirtualHosts, `mod_proxy`, `mod_ssl`, `mod_rewrite`, security headers (`apachectl`) |
| `tomcat-java-apps` | hands-on | **300** | Tomcat `server.xml`, `setenv.sh` JVM/G1GC tuning, JNDI DataSources, `tomcat-users.xml` RBAC |
| `app-servers-middleware` | hands-on | **320** | HAProxy, Traefik, Caddy, Gunicorn, uWSGI, PM2, PHP-FPM pools, Varnish cache |
| `web-troubleshooting` | hands-on | **320** | Break/fix: 502/504 errors, Apache/Nginx syntax outages, weak TLS, Tomcat OOM |
| `infra-sysadmin` | hands-on | **110** | LVM, ext4/xfs fstab, `/etc/hosts`, UFW rules, kernel `sysctl` tuning |
| `linux-troubleshooting` | hands-on | **310** | Break/fix: SSH drop-ins, secrets perms, fstab flags, sysctl regressions, cron |
| `networking-vpn-dns` | hands-on | **300** | BIND9 zones, CoreDNS, WireGuard VPN, Keepalived VRRP, `nftables` |
| `databases-messaging` | hands-on | **300** | PostgreSQL, MySQL/MariaDB, Redis hardening, RabbitMQ, Kafka, Elasticsearch |
| `storage-backup-dr` | hands-on | **310** | ZFS datasets, mdadm RAID, NFS exports, Samba shares, Restic backup scripts |
| `rhel-systemd-advanced` | hands-on | **310** | systemd `.socket`/`.path`/`.slice`, `tmpfiles.d`, `udev` rules |
| `edge-cdn-mail-voip` | hands-on | **310** | Postfix SMTP, Dovecot IMAP, Squid proxy, Cloudflared tunnels, Suricata IDS |
| `devops-sre` | hands-on | **110** | Bash scripts, incident forensics, Docker containers, OpenSSL TLS pairs |
| `scripting-automation` | hands-on | **300** | Executable Bash &amp; Python automation scripts |
| `sre-chaos-reliability` | hands-on | **310** | Chaos Mesh, k6 load tests, error budgets, runbooks, game days |
| `observability-cicd` | hands-on | **90** | Prometheus alerts (`promtool`), Loki pipelines, GitHub Actions, SRE SLOs |
| `security-hardening` | hands-on | **100** | Account lockout, UFW blocks, SUID cleanup, `auditd`, `fail2ban`, SSH drop-ins |
| `iam-ldap-sso` | hands-on | **310** | OpenLDAP LDIF, Kerberos realms, SSSD, OIDC/Keycloak, PAM faillock |
| `security-compliance-devsecops` | hands-on | **310** | OPA Rego, Kyverno ClusterPolicies, Falco rules, AppArmor, Vault HCL |
| `ansible-automation` | hands-on | **110** | Inventories, playbooks (`--syntax-check`), `group_vars`/vault, handlers |
| `terraform-iac` | hands-on | **110** | AWS/GCP/Azure resources, variables, modules, workspaces, security group IaC |
| `cloud-aws-gcp-azure` | hands-on | **300** | AWS IAM/S3, GCP IAM/GKE, Azure Bicep/AKS, Cloud-Init bootstrap |
| `containers-k8s-ops` | hands-on | **100** | Hardened Dockerfiles, Compose, K8s manifests/RBAC/NetPol, Helm v2 charts |
| `cicd-gitops-advanced` | hands-on | **300** | GitLab CI, Jenkinsfiles, Argo CD, Flux Kustomizations, Trivy CVE gates |
| `kubernetes-troubleshooting` | hands-on | **310** | Break/fix: CrashLoopBackOff, ImagePullBackOff, OOMKilled, Selector, Privileged |
| `service-mesh-api-gw` | hands-on | **310** | Istio VirtualService/PeerAuth mTLS, Envoy, Kong, APISIX |
| `data-engineering-streaming` | hands-on | **310** | Airflow DAGs, Spark submit, dbt SQL models, ClickHouse, Debezium CDC |
| `finops-platform-idp` | hands-on | **310** | Backstage IDP, Crossplane claims, KEDA, Karpenter, FinOps budgets |
| `linux-cert-mcq` | mcq | **140** | Scenario MCQs spanning Linux, Infra, Security, Ansible, Terraform, K8s &amp; SRE |

## Interactive Career Roadmaps

Open the **Roadmaps** tab inside the app for 7 guided paths with live score badges:
1. Linux Root &amp; SysAdmin Mastery
2. Middleware, Apache, Tomcat &amp; Web Servers
3. DevOps, Ansible, Terraform &amp; GitOps Engineer
4. Cloud, Networking &amp; Platform Engineer
5. Security Hardening &amp; Production SRE
6. Internal Developer Platform, Data &amp; Storage
7. DevSecOps, IAM, Service Mesh &amp; K8s Rescue

## GitHub Actions CI &amp; Deep Lab Validation

Every push/PR runs [`.github/workflows/ci.yml`](.github/workflows/ci.yml):
1. **`validate-labs`**: `python3 scripts/validate_all_labs.py` — validates every track's `exam.json`, weights sum = 100, `tips.md`, global title/prompt uniqueness, `question.md`, `hints.md`, `checks.json`, runnable ```` ```bash ```` solution blocks, HTTPS `docs[]`, and MCQ keys.
2. **`test-backend-and-solutions`**: `go vet ./...`, executes &amp; grades **all 7,082 hands-on labs** end-to-end (`go test -count=1 ./...`), and builds `bin/lf-server`.
3. **`build-frontend`**: `npm ci && npm run build` inside `web/`.

## Developer Commands

```bash
./lf doctor      # check Go / Node / Python / optional Docker
./lf validate    # run deep CI lab validator (7,222 unique labs)
./lf test        # run sandbox + all 7,082 hands-on E2E tests
./lf build       # rebuild Go binary + React SPA
./lf up          # launch at http://localhost:8091
```

## License

Licensed under the [Apache License 2.0](LICENSE).
