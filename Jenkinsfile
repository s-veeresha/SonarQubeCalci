
stage('Docker Hub Push') {
    steps {
        echo 'Pushing Docker image to Docker Hub'

        withCredentials([
            usernamePassword(
                credentialsId: 'dockerhub-pat-new',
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
