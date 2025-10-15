from flask import Flask, jsonify
import random

app = Flask(__name__)

@app.route('/api/data', methods=['GET'])
def get_json_data():
    """Route that returns JSON data"""
    data = {
        'id': random.randint(1, 100),
        'name': 'Sample Data',
        'description': 'This is a sample JSON response from Flask',
        'status': 'success',
        'items': [
            {'id': 1, 'value': 'item1'},
            {'id': 2, 'value': 'item2'},
            {'id': 3, 'value': 'item3'}
        ]
    }
    return jsonify(data)

@app.route('/', methods=['GET'])
def home():
    """Home route"""
    return jsonify({'message': 'Welcome to the Flask JSON API!'})

if __name__ == '__main__':
    app.run(debug=True, host='0.0.0.0', port=5000)
