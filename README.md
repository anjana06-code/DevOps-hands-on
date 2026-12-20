\# Task 1 – Automate Code Deployment Using CI/CD Pipeline



\## 1. Project Overview



This project demonstrates the development and containerization of a simple Node.js web application as part of a DevOps internship assignment.



The application is tested locally and packaged into a Docker image. The project is prepared for integration with a GitHub Actions CI/CD workflow.



\## 2. Technologies Used



\- Node.js

\- npm

\- Docker

\- Git

\- GitHub

\- GitHub Actions (planned CI/CD integration)



\## 3. Project Structure



```text

Task-1-CICD-Pipeline/

│

├── .dockerignore

├── Dockerfile

├── app.js

├── message.js

├── message.test.js

├── package.json

├── package-lock.json

├── README.md

│

└── screenshots/

&#x20;   ├── 01-project-setup.png

&#x20;   ├── 02-docker-commands.png

&#x20;   ├── 03-local-application.png

&#x20;   ├── 04-docker-build.png

&#x20;   └── 05-docker-desktop.png

```



\## 4. Application Details



A basic HTTP server is developed using Node.js.



The application runs on port `3000` and displays the following message:



```text

Hello! My CI/CD pipeline is working.

```



\## 5. Run the Application Locally



\### Install dependencies



```bash

npm install

```



\### Run application tests



```bash

npm test

```



\### Start the application



```bash

npm start

```



Open the application in your browser:



```text

http://localhost:3000

```



\## 6. Docker Implementation



The application is containerized using a Dockerfile based on the official Node.js Alpine image.



\### Build the Docker image



```bash

docker build -t nodejs-demo-app .

```



\### List available Docker images



```bash

docker images

```



\### Run the Docker container



```bash

docker run -d -p 3000:3000 --name nodejs-demo nodejs-demo-app

```



\### Verify the running container



```bash

docker ps

```



\### Stop and remove the container



```bash

docker stop nodejs-demo

docker rm nodejs-demo

```



\## 7. Git and GitHub Commands



The following commands were used to initialize the local Git repository, create a separate branch for Task 1, commit the project, and push it to GitHub.



\### Initialize Git



```bash

git init

git branch -M main

```



\### Create the Task 1 branch



```bash

git switch -c task-1-cicd

```



\### Add and commit project files



```bash

git add .

git commit -m "Complete Task 1 Node.js Docker CI CD setup"

```



\### Create the GitHub repository



```bash

gh repo create DevOps-hands-on --public --description "DevOps internship hands-on tasks" --source=. --remote=origin

```



\### Push the Task 1 branch



```bash

git push -u origin task-1-cicd

```



\## 9. Outcome



\- Developed a Node.js web application.

\- Successfully executed the application locally.

\- Created and tested a Docker image.

\- Ran the application inside a Docker container.

\- Verified the container and Docker image.

\- Created a GitHub repository and pushed the project to a dedicated branch.



\## 10. Repository Information



\*\*GitHub Repository:\*\* \[DevOps-hands-on](https://github.com/anjana06-code/DevOps-hands-on)



\*\*Task Branch:\*\* `task-1-cicd`



\*\*Status:\*\* Local application and Docker testing completed. GitHub Actions CI/CD integration is the next implementation stage.


## Task 2: Jenkins CI/CD Pipeline

### Objective
Created a Jenkins CI/CD pipeline to automate the build, testing, and deployment of a Node.js application using Docker.

### Tools Used
- Jenkins
- Git and GitHub
- Node.js and npm
- Docker Desktop

### Pipeline Stages

1. **Build:** Installs project dependencies using `npm ci`.
2. **Test:** Runs automated tests using `npm test`.
3. **Deploy:** Builds the Docker image and runs the application in a Docker container.

### Jenkins Configuration
- Jenkins Job: `task-2-jenkins-pipeline`
- GitHub Branch: `task-2-jenkins`
- Pipeline Definition: Pipeline script from SCM
- Pipeline File: `Jenkinsfile`

### Deployment Details
- Docker Image: `nodejs-demo-app`
- Container Name: `nodejs-demo-jenkins`
- Application URL: `http://localhost:3001`
- Container Port: `3000`
- Host Port: `3001`

### Screenshots

![Jenkins Pipeline Success](screenshots/06-jenkins-pipeline-success.png)

![Jenkins Console Output](screenshots/07-jenkins-console-output.png)

![Docker Container Running](screenshots/08-docker-container-running.png)

![Deployed Application](screenshots/09-jenkins-deployed-app.png)

### Outcome
Successfully configured and executed a Jenkins CI/CD pipeline with automated dependency installation, testing, Docker image creation, and container deployment.
