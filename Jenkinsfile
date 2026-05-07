pipeline {
    agent any
    
    environment {
        DOCKER_REGISTRY = "docker.io"
        IMAGE_NAME = "portfolio-website"
        IMAGE_TAG = "${BUILD_NUMBER}"
    }
    
    stages {

        stage('Clean Workspace') {
            steps {
                deleteDir()
            }
        }

        stage('Code Pull') {
            steps {
                echo "Pulling code from GitHub..."
                checkout scm
            }
        }
        
        stage('Build') {
            steps {
                echo "Building Docker image..."
                sh 'docker build -t portfolio-website:${IMAGE_TAG} .'
            }
        }
        
        stage('Push to Registry') {
            steps {
                echo "Pushing to Docker Hub..."
                sh 'docker push portfolio-website:${IMAGE_TAG}'
            }
        }
        
        stage('Deploy to Kubernetes') {
            steps {
                echo "Deploying to Kubernetes..."
                sh 'kubectl apply -f k8s/deployment.yaml'
                sh 'kubectl apply -f k8s/service.yaml'
            }
        }
    }
}
