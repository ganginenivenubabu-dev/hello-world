# Use official Python runtime as a parent image
FROM python:3.9-slim

# Set the working directory in the container
WORKDIR /app

# Install Flask
RUN pip install flask pyOpenSSL

# Create a self-signed certificate
RUN openssl req -x509 -newkey rsa:4096 -nodes -out cert.pem -keyout key.pem -days 365 -subj "/CN=localhost"

# Copy the current directory contents into the container at /app
COPY . /app

# Create a Flask application with HTML template
RUN echo 'from flask import Flask\n\
app = Flask(__name__)\n\
\n\
@app.route("/")\n\
def hello():\n\
    return """\n\
    <!DOCTYPE html>\n\
    <html lang="en">\n\
    <head>\n\
        <meta charset="UTF-8">\n\
        <meta name="viewport" content="width=device-width, initial-scale=1.0">\n\
        <title>Welcome</title>\n\
        <style>\n\
            body {\n\
                margin: 0;\n\
                padding: 0;\n\
                display: flex;\n\
                justify-content: center;\n\
                align-items: center;\n\
                min-height: 100vh;\n\
                background: linear-gradient(45deg, #2193b0, #6dd5ed);\n\
                font-family: Arial, sans-serif;\n\
            }\n\
            .container {\n\
                background: rgba(255, 255, 255, 0.9);\n\
                padding: 2rem 4rem;\n\
                border-radius: 15px;\n\
                box-shadow: 0 8px 32px rgba(0,0,0,0.1);\n\
                text-align: center;\n\
                transform: translateY(-20px);\n\
                animation: float 3s ease-in-out infinite;\n\
            }\n\
            h1 {\n\
                color: #2193b0;\n\
                font-size: 2.5em;\n\
                margin-bottom: 0.5em;\n\
            }\n\
            .subtitle {\n\
                color: #666;\n\
                font-size: 1.2em;\n\
                margin-top: 0.5em;\n\
            }\n\
            @keyframes float {\n\
                0% { transform: translateY(-20px); }\n\
                50% { transform: translateY(-10px); }\n\
                100% { transform: translateY(-20px); }\n\
            }\n\
        </style>\n\
    </head>\n\
    <body>\n\
        <div class="container">\n\
            <h1>Welcome to Hello World!!</h1>\n\
            <div class="subtitle">By Venu Gangineni</div>\n\
        </div>\n\
    </body>\n\
    </html>\n\
    """\n\
\n\
if __name__ == "__main__":\n\
    app.run(host="0.0.0.0", port=8080, ssl_context=("cert.pem", "key.pem"))' > app.py

# Expose port 8080
EXPOSE 8080

# Command to run the application
CMD ["python", "app.py"]%        
