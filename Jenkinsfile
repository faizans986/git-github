pipeline {
    agent any

    stages {
        stage('Checkout') {
            steps {
                git branch: 'main',
                    url: 'https://github.com/faizans986/git-github.git'
            }
        }

        stage('Copy Cookbook to Webserver') {
            steps {
                sh '''
                scp -i ~/.ssh/my-key.pem -r cookbooks/my_webserver ec2-user@18.234.235.124:/home/ec2-user/
                '''
            }
        }

        stage('Run Chef on Webserver') {
            steps {
                sh '''
                ssh -i ~/.ssh/my-key.pem ec2-user@18.234.235.124                 "sudo chef-client --local-mode --runlist 'recipe[my_webserver::default]'"
                '''
            }
        }
    }
}
