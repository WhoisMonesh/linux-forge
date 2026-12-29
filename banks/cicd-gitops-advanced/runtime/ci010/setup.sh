#!/usr/bin/env bash
mkdir -p /opt/gitops/gitlab/atlas
cat <<'EOF' > /opt/gitops/gitlab/atlas/.gitlab-ci.yml
---
# Production YAML configuration (gitlab-ci-pipeline-for-atlas | cicd-gitops-advanced/ci010)
stages: [test, build, deploy]
deprecated_ci_target
  stage: test
  script:
    - echo testing atlas
# Metadata baseline
# managed-by: linux-forge-ops
# environment: production
EOF
