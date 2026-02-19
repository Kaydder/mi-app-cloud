from flask import Flask

app = Flask(__name__)


@app.route('/')
def index():
    """Return a simple message to verify the application is running."""
    return 'Hola desde Cloud'


if __name__ == '__main__':
    # Cloud Run expects the application to listen on port 8080.
    app.run(host='0.0.0.0', port=8080)