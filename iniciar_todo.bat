@echo off
title Lanzador de EduPerformance
echo ==============================================================
echo        Iniciando la plataforma integrada EduPerformance
echo ==============================================================

echo [1/3] Iniciando el Backend (Spring Boot en puerto 8080)...
start "EduPerformance - Backend (Spring Boot)" cmd /k "cd EduPerformanceBack && mvnw spring-boot:run"

echo [2/3] Iniciando el Microservicio Analitico (FastAPI en puerto 8000)...
start "EduPerformance - Analisis (FastAPI)" cmd /k "cd Proyecto_analisis_Python && .venv\Scripts\activate && pip install -r requirements.txt && uvicorn microservicio:app --reload --port 8000"

echo [3/3] Iniciando el Frontend (React + Vite)...
start "EduPerformance - Frontend (Vite)" cmd /k "cd EduPerformanceFront && npm install && npm run dev"

echo ==============================================================
echo   ¡Todo listo! Los tres servicios se estan iniciando en
echo   ventanas separadas de consola.
echo   - Backend: http://localhost:8080
echo   - Swagger Docs: http://localhost:8080/swagger-ui/index.html
echo   - FastAPI: http://localhost:8000/docs
echo   - Frontend: http://localhost:5173
echo ==============================================================
pause
