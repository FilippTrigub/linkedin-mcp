FROM python:3.12-slim
ENV PYTHONUNBUFFERED=1 PYTHONDONTWRITEBYTECODE=1 PIP_NO_CACHE_DIR=1
ENV LINKEDIN_CLIENT_ID=
ENV LINKEDIN_CLIENT_SECRET=
ENV LINKEDIN_REDIRECT_URI=http://localhost:3000/callback
WORKDIR /app
COPY linkedin_mcp ./linkedin_mcp
RUN pip install --no-cache-dir "httpx>=0.28.1" "mcp[cli]>=1.2.0" "pydantic>=2.10.5" "pydantic-settings>=2.7.1" "python-dotenv>=1.0.1" "python-jose[cryptography]>=3.3.0"
ENV PYTHONPATH=/app
EXPOSE 3000
CMD ["python", "-m", "linkedin_mcp"]
