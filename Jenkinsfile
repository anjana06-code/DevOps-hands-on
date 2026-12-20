
pipeline {
    agent any

    environment {
        DOCKER_HOST = 'npipe:////./pipe/dockerDesktopLinuxEngine'
    }

    stages {
        stage('Build') {
            steps {
                echo 'Installing Node.js dependencies'
                bat 'npm ci'
            }
        }

        stage('Test') {
            steps {
                echo 'Running application tests'
                bat 'npm test'
            }
        }

        stage('Deploy') {
            steps {
                echo 'Building Docker image'
                bat 'docker build -t nodejs-demo-app .'

                echo 'Removing previous deployment if it exists'
                bat 'docker rm -f nodejs-demo-jenkins || exit /b 0'

                echo 'Deploying application container'
                bat 'docker run -d --name nodejs-demo-jenkins -p 3001:3000 nodejs-demo-app'
            }
        }
    }
}
