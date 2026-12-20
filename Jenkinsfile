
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
                echo 'Checking Docker connection'
                bat 'docker info'

                echo 'Building Docker image'
                bat 'docker build -t nodejs-demo-app .'
            }
        }
    }
}
