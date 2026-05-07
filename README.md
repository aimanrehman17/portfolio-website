# Portfolio Website - DevOps Coursework

A professional portfolio website deployed using Docker, Kubernetes, and Jenkins CI/CD pipeline.

## Project Overview

This project demonstrates modern DevOps practices including:
- Version control with Git
- Containerization with Docker
- Container orchestration with Kubernetes
- CI/CD automation with Jenkins

## Technology Stack

- **Frontend**: HTML5, CSS3, JavaScript
- **Containerization**: Docker
- **Orchestration**: Kubernetes (Minikube)
- **CI/CD**: Jenkins
- **Version Control**: Git/GitHub
- **Web Server**: Nginx

## Setup Instructions

### Local Development
1. Clone the repository
2. Open `index.html` in a web browser

### Docker Deployment
```bash
docker build -t portfolio-website:1.0.0 .
docker run -d -p 8081:8081 portfolio-website:1.0.0
```

### Kubernetes Deployment
```bash
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml
```

## Author

Aiman Rehman - DevOps Engineer

## License

MIT License
