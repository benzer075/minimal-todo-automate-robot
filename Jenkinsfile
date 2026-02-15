pipeline {
    agent any

    environment {
        RESULTS_DIR = 'results'
    }

    stages {
        stage('Checkout Code From Git') {
            steps {
                git branch: 'main', 
                    url: 'https://github.com/benzer075/minimal-todo-automate-robot'
            }
        }

        stage('Install Dependencies') {
            steps {
                sh 'pip install --upgrade pip'
                sh 'pip install -r requirements.txt'
            }
        }

        stage('Start Appium Server') {
            steps {
                script {
                    sh 'nohup appium --log-level error > appium.log 2>&1 &'
                    sleep 5
                }
            }
        }

        stage('Run Test Automate') {
            steps {
                script {
                    echo "🚀 Running automated tests..."
                    sh "robot -d ${RESULTS_DIR} tests/minimal-todo.robot || true"
                }
            }
        }

        stage('Publish Results') {
            steps {
                // ใช้ Robot Publisher Plugin เพื่อแสดงกราฟและรายงานผล
                // หากยังไม่ได้ลง Plugin ให้ใช้ junit 'results/output.xml' ตามเดิมได้ 
                step([$class: 'RobotPublisher',
                    outputPath: "${RESULTS_DIR}",
                    outputFileName: 'output.xml',
                    reportFileName: 'report.html',
                    logFileName: 'log.html',
                    disableArchiveOutput: false,
                    passThreshold: 100.0,
                    unstableThreshold: 80.0
                ])
            }
        }
    }

    post {
        always {
            archiveArtifacts artifacts: "${RESULTS_DIR}/**", allowEmptyArchive: true
            sh "pkill -f appium || true"
        }
        failure {
            echo '❌ Test failed' [cite: 6]
        }
        success {
            echo '✅ Test passed' [cite: 6]
        }
    }
}