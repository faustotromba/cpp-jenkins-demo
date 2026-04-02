pipeline {
    agent any

    stages {

        stage('Checkout') {
            steps {
                echo 'Clonazione del repository...'
                checkout scm
            }
        }

        stage('Build Docker Image') {
            steps {
                echo 'Costruzione immagine Docker con GCC...'
                sh 'docker build -t cpp-hello-world .'
            }
        }

        stage('Run Program') {
            steps {
                echo 'Esecuzione del programma C++ nel container...'
                sh 'docker run --rm cpp-hello-world'
            }
        }

        stage('Cleanup') {
            steps {
                echo 'Pulizia immagine Docker...'
                sh 'docker rmi cpp-hello-world'
            }
        }
    }

    post {
        success {
            echo 'Pipeline completata con successo!'
        }
        failure {
            echo 'Qualcosa è andato storto.'
        }
    }
}