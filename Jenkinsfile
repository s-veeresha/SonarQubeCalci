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
        echo 'Checking Docker Hub authentication'

        withCredentials([
            usernamePassword(
                credentialsId: 'dockerhub-pat-check',
                usernameVariable: 'DOCKER_USER',
                passwordVariable: 'DOCKER_TOKEN'
            )
        ]) {
            bat '''
                @echo off

                echo Checking Docker username...
                echo Username: %DOCKER_USER%

                powershell -NoProfile -Command "Write-Host ('Token length: ' + $env:DOCKER_TOKEN.Length)"

                if "%DOCKER_USER%"=="" exit /b 1

                echo Testing Docker Hub login...

                echo %DOCKER_TOKEN% | docker login --username %DOCKER_USER% --password-stdin

                if errorlevel 1 exit /b 1

                echo Docker Hub login successful!

                docker push %IMAGE_NAME%:%IMAGE_TAG%

                if errorlevel 1 exit /b 1

                docker logout
            '''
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
