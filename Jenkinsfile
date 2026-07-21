pipeline {
    agent any

    stages {
        stage('Build'){
            steps {
                echo 'this is the first stage'
            }
        }
        stage('Docker Build'){
            steps{
                echo 'here i am building docker image'
            }
        }
        stage('Test'){
            steps{
                echo 'here i am testing the declaration'
            }
        }
        stage('Test webhooks'){
            steps{
                echo 'here i am testing the github webhooks changed'
            }
        }
    }
}