# 1. Define qual é o "sistema operacional" base. Vamos usar um que já tem Python.
FROM python:3.9-slim

# 2. Define a pasta de trabalho dentro do container.
WORKDIR /app

# 3. Copia o arquivo de requisitos do seu computador para dentro do container.
COPY requirements.txt .

# 4. Instala as dependências que o código precisa.
RUN pip install --no-cache-dir -r requirements.txt

# 5. Copia o resto do nosso código (o arquivo app.py) para o container.
COPY . .

# 6. Avisa que o container vai se comunicar na porta 5000.
EXPOSE 5000

# 7. O comando que o container deve executar assim que ligar.
CMD ["python", "app.py"]