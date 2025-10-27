pipeline {
    agent any
    
    stages {
        stage('Hello') {
            steps {
                echo 'Hello from Jenkins!'
                echo 'Build triggered successfully'
                sh 'ls -la'
            }
        }
        stage('Build') {
            steps {
                echo 'Building application...'
                sh '''
                    echo "Build steps would go here"
                    echo "Current directory:"
                    pwd
                    echo "Files:"
                    ls -la
                '''
            }
        }
    }
    post {
        always {
            echo 'Build completed'
        }
        success {
            echo 'Build succeeded!'
        }
        failure {
            echo 'Build failed!'
        }
    }
}

