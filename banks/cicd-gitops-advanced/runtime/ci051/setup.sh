#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/nexus
cat <<'EOF' > /opt/gitops/gitlab/nexus/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-nexus | cicd-gitops-advanced/ci051)
stages: [test, build, deploy]
legacy_runner_stage
  stage: test
  script:
    - echo testing nexus
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
