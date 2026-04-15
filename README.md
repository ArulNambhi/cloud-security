# Full-Stack Cloud Architecture Project

This project includes a React frontend, a Node.js/Express backend, a PostgreSQL database, Prometheus/Grafana for monitoring, and Terraform for cloud deployment.

## How to Run Locally (Docker Compose)
The easiest way to run the entire project suite is using Docker Compose. Make sure you have Docker Desktop running.

1. Navigate to the root directory of the project (`d:\cloud`).
2. Run the following command to build and start all containers:
   ```bash
   docker-compose up --build
   ```
3. Once running, you can access the various services at these URLs:
   - **Frontend (React)**: http://localhost:5173
   - **Backend API (Node.js)**: http://localhost:3000
   - **Database (PostgreSQL)**: localhost:5432
   - **Prometheus (Metrics)**: http://localhost:9090
   - **Grafana (Monitoring)**: http://localhost:3001
     - *Default Credentials*: `admin` / `admin` (or whatever you configured in the compose file)

To stop the services, press `Ctrl+C` in the terminal, or run:
```bash
docker-compose down
```

## How to Run for Active Development (Without Docker)
If you want to actively edit the frontend or backend code with hot-reloading, you can run them directly on your machine.

### 1. Database
You will need a PostgreSQL database running. You can start just the database using Docker:
```bash
docker-compose up -d db
```

### 2. Backend Setup
The backend requires environment variables to connect to the database.
1. Open a new terminal and navigate to the backend folder:
   ```bash
   cd backend
   ```
2. Install dependencies:
   ```bash
   npm install
   ```
3. Create a `.env` file in the `backend` folder and add:
   ```env
   POSTGRES_HOST=localhost
   POSTGRES_PORT=5432
   POSTGRES_USER=admin
   POSTGRES_PASSWORD=password123
   POSTGRES_DB=taskdb
   PORT=3000
   JWT_SECRET=supersecretdevkey
   ```
4. Start the development server (auto-reloads on save):
   ```bash
   npm run dev
   ```

### 3. Frontend Setup
1. Open a new terminal and navigate to the frontend folder:
   ```bash
   cd frontend
   ```
2. Install dependencies:
   ```bash
   npm install
   ```
3. Start the Vite development server:
   ```bash
   npm run dev
   ```

## Cloud Deployment (Terraform)
This project includes Terraform configurations for deploying to the cloud.

1. Navigate to the `terraform` directory:
   ```bash
   cd terraform
   ```
2. Initialize Terraform (downloads providers):
   ```bash
   terraform init
   ```
3. Preview the infrastructure changes:
   ```bash
   terraform plan
   ```
4. Apply to provision the infrastructure:
   ```bash
   terraform apply
   ```
