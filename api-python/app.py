
from flask import Flask, jsonify
import mysql.connector

app = Flask(__name__)

db = mysql.connector.connect(
    host="localhost",
    user="root",
    password="root",
    database="LibraryManagement"
)

@app.route("/books")
def get_books():
    cursor = db.cursor(dictionary=True)
    cursor.execute("SELECT * FROM Books")
    result = cursor.fetchall()
    return jsonify(result)

if __name__ == "__main__":
    app.run(debug=True)
