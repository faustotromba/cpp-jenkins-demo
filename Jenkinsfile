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
				echo 'Esecuzione test unitari Python...'
				sh 'docker run --rm cpp-hello-world python3 ./tests/test_main.py'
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
				sh '''
					mkdir -p $WORKSPACE/artifacts
					docker create --name temp-container cpp-hello-world
					docker cp temp-container:/app/hello_world $WORKSPACE/artifacts/
					docker rm temp-container
				'''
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