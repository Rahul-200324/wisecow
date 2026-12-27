pipeline {

    agent any

    stages {

        stage('Checkout Source Code') {
            steps {
                git branch: 'main',
                    url: 'https://github.com/Rahul-200324/wisecow.git'
            }
        }

        stage('Build Docker Image') {
            steps {
                    bat"""
                        docker build -t wisecow:v1 .
                    """
                }
            }
        }

        stage('Test Docker Image') {
            steps {
                bat """
                    docker run --rm wisecow:v1
                """
            }
        }

        stage('Login to Docker Hub') {
            steps {
                    bat '''
                        docker login -u rahul242003

                    '''
                }
            }
        }

        stage('Push Docker Image') {
            steps {
                bat """
                    docker tag wisecow:v1 \
                        rahul242003/wisecow:latest

                    docker push rahul242003/wisecow:latest
                """
            }
}