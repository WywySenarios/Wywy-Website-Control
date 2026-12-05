pipeline {
  agent { label 'generic' }

  options {
    disableConcurrentBuilds()
    buildDiscarder(logRotator(numToKeepStr: '30'))
  }

  stages {
    stage('betterleaks') {
      agent { label 'betterleaks' }
      steps {
        withChecks('betterleaks') {
          sh 'betterleaks git . --config .betterleaks.toml --redact --no-banner --verbose'
        }
      }
    }

    stage('ansible-code-check') {
      steps {
        withChecks('ansible-code-check') {
          sh './scripts/install/ansible.sh'
          sh 'make -C test/ansible lint'
          sh 'make -C test/ansible ruff'
          sh 'make -C test/ansible syntax'
          sh 'make -C test/ansible pytest'
          sh 'make -C test/ansible mypy'
        }
      }
    }

    stage('tofu-checks') {
      agent { label 'tofu' }
      steps {
        withChecks('tofu-checks') {
          sh 'make -C test/terraform fmt'
          sh 'make -C test/terraform validate'
          sh 'make -C test/terraform test'
        }
      }
    }

    stage('k8s-manifests') {
      agent { label 'manifests' }
      steps {
        withChecks('k8s-manifests') {
          sh 'make -C test/k8s yaml'
          sh 'make -C test/k8s schema'
          sh 'make -C test/k8s sops'
          sh 'make -C test/k8s policy'
        }
      }
    }
  }

  post {
    always {
      cleanWs()
    }
  }
}
