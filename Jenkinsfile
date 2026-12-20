pipeline {
    agent any

    stages {
        stage('Build') {
            steps {
                bat 'npm ci'
            }
        }

        stage('Test') {
            steps {
                bat 'npm test'
            }
        }

        stage('Deploy') {
            steps {
                bat 'docker build -t nodejs-demo-app .'
            }
        }
    }
}