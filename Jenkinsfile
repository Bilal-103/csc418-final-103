pipeline {
    agent any

    options {
        timestamps()
        disableConcurrentBuilds()
    }

    triggers {
        pollSCM('* * * * *')
    }

    stages {
        stage('Test') {
            steps { sh 'mvn -B test' }
        }
        stage('Package') {
            steps { sh 'mvn -B package -DskipTests' }
        }
        stage('Build image') {
            steps { sh 'docker build -t shopcalc-103:$BUILD_NUMBER -t shopcalc-103:latest .' }
        }
        stage('Approval') {
            options { timeout(time: 10, unit: 'MINUTES') }
            steps { input message: 'Deploy this build?', ok: 'Deploy' }
        }
        stage('Deploy') {
            steps {
                sh 'docker rm -f shopcalc-103 || true'
                sh 'docker run -d --name shopcalc-103 --restart unless-stopped -p 8103:8080 -e REG_NO=FA23-BSE-103 shopcalc-103:$BUILD_NUMBER'
            }
        }
        stage('Smoke test') {
            steps {
                sh '''
                    sleep 5
                    test "$(curl -fsS 'http://localhost:8103/score?x=5')" = "42"
                    test "$(curl -fsS 'http://localhost:8103/score?x=10')" = "72"
                    echo "Smoke test passed"
                '''
            }
        }
    }
}
