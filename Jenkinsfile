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
                echo 'Costruzione immagine Docker...'
                sh 'docker build -t cpp-hello-world .'
            }
        }

        stage('Run Tests') {
            steps {
                echo 'Esecuzione test unitari...'
                sh 'docker run --rm cpp-hello-world ./run_tests'
            }
        }

        stage('Run Program') {
            steps {
                echo 'Esecuzione del programma...'
                sh 'docker run --rm cpp-hello-world ./hello_world'
            }
        }

        stage('Save Artifact') {
            steps {
                echo 'Salvataggio del binario...'
                sh 'docker run --rm -v $WORKSPACE/artifacts:/output cpp-hello-world cp ./hello_world /output/'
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
            archiveArtifacts artifacts: 'artifacts/hello_world', fingerprint: true
            echo 'Pipeline completata con successo!'
        }
        failure {
            echo 'Qualcosa è andato storto.'
        }
    }
}