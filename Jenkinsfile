pipeline {
  agent any
  environment {
    IMAGE_NAME = 'sample-app'
    REGISTRY_URL = 'YOUR_CONTAINER_REGISTRY'
    REGISTRY_CREDENTIALS = 'container-registry-credentials'
  }
  stages {
    stage('Checkout') { steps { checkout scm } }
    stage('Test') {
      steps {
        sh '''
          python3 -m venv .venv
          . .venv/bin/activate
          pip install -r requirements.txt
          pytest -q
        '''
      }
    }
    stage('Build') {
      steps { sh 'docker build -t $IMAGE_NAME:$BUILD_NUMBER .' }
    }
    stage('Publish') {
      when { branch 'main' }
      steps {
        withCredentials([usernamePassword(credentialsId: "${REGISTRY_CREDENTIALS}", usernameVariable: 'REGISTRY_USER', passwordVariable: 'REGISTRY_PASSWORD')]) {
          sh '''
            echo "$REGISTRY_PASSWORD" | docker login "$REGISTRY_URL" --username "$REGISTRY_USER" --password-stdin
            docker tag "$IMAGE_NAME:$BUILD_NUMBER" "$REGISTRY_URL/$IMAGE_NAME:$BUILD_NUMBER"
            docker push "$REGISTRY_URL/$IMAGE_NAME:$BUILD_NUMBER"
            docker logout "$REGISTRY_URL"
          '''
        }
      }
    }
  }
  post { always { cleanWs() } }
}
