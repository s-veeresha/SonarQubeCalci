pipeline {

    agent any

    tools {
        jdk 'jdk25'
        maven 'maven3'
    }

    environment {
        IMAGE_NAME = 'veeresha22/calculator'
        IMAGE_TAG = 'latest'
    }

    stages {

        stage('Checkout') {
            steps {
                echo 'Fetching source code from GitHub'
                checkout scm
            }
        }

        stage('Maven Build and Test') {
            steps {
                echo 'Compiling Java application and running JUnit tests'
                bat 'mvn -B clean verify'
            }
            post {
                always {
                    junit '**/target/surefire-reports/*.xml'
                }
            }
        }

        stage('SonarQube Analysis') {
            steps {
                echo 'Performing static code analysis'

                withSonarQubeEnv('SonarQube-Local') {
                    bat 'mvn -B sonar:sonar'
                }
            }
        }

        stage('Docker Build') {
            steps {
                echo 'Building Docker image'

                bat 'docker build -t %IMAGE_NAME%:%IMAGE_TAG% .'
            }
        }

        stage('Docker Hub Push') {
            steps {
                echo 'Pushing Docker image to Docker Hub'

                withCredentials([
                    usernamePassword(
                        credentialsId: 'dockerhub-pat-check',
                        usernameVariable: 'DOCKER_USER',
                        passwordVariable: 'DOCKER_TOKEN'
                    )
                ]) {
                    powershell '''
    $env:DOCKER_TOKEN | docker login --username $env:DOCKER_USER --password-stdin

    if ($LASTEXITCODE -ne 0) {
        exit 1
    }

    docker push "$env:IMAGE_NAME`:$env:IMAGE_TAG"

    if ($LASTEXITCODE -ne 0) {
        exit 1
    }

    docker logout
'''
                }
            }
        }
    }

    post {
        success {
            echo 'SUCCESS: Build, Tests, SonarQube Analysis and Docker Hub Push completed!'
        }

        failure {
            echo 'FAILED: Check Jenkins Console Output.'
        }

        always {
            echo 'Pipeline execution finished.'
        }
    }
}
