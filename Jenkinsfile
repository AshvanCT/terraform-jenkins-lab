pipeline {
    agent { label 'Ubuntu-Agent-1' }

    parameters {
        string(
            name: 'FILE_CONTENT',
            defaultValue: 'Hello from Jenkins',
            description: 'Enter content for the file'
        )
    }
    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }
        stage('Terraform Init') {
            steps {
                sh 'terraform init'
            }
        }
        stage('Terraform Apply') {
            steps {
                sh 'terraform apply -var="content=${FILE_CONTENT}" -auto-approve'
            }
        }
    }
}
