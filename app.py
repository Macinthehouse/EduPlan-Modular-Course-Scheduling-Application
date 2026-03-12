from flask import Flask, request, jsonify, send_from_directory
from flask_sqlalchemy import SQLAlchemy
import sqlite3

app = Flask(__name__)
app.config['SQLALCHEMY_DATABASE_URI'] = 'sqlite:///motorcycleparts.db'
app.config['SQLALCHEMY_TRACK_MODIFICATIONS'] = False
db = SQLAlchemy(app)

def get_db_connection():
    conn = sqlite3.connect('motorcycleparts.db')
    conn.row_factory = sqlite3.Row
    return conn

@app.route('/motorcycle/parts', methods=['GET'])
def get_motorcycle_parts():
    # Parse query parameters for make, model, and year
    make = request.args.get('make')
    model = request.args.get('model')
    year = request.args.get('year')

    conn = get_db_connection()

    # Fetch the Motorcycle_ID dynamically
    motorcycle_query = """
        SELECT Motorcycle_ID FROM Motorcycles 
        WHERE Make = ? AND Model = ? AND Year = ?
    """
    motorcycle = conn.execute(motorcycle_query, (make, model, year)).fetchone()

    if not motorcycle:
        conn.close()
        return jsonify({"error": "Motorcycle not found"}), 404

    motorcycle_id = motorcycle["Motorcycle_ID"]

    # Fetch the parts associated with the Motorcycle_ID
    parts_query = """
        SELECT 
            p.Name AS Part_Name,
            p.Type AS Part_Type,
            p.Attribute AS Part_Attribute,
            r.Name AS Retailer_Name,
            r.Website_URL,
            pr.Price AS Retailer_Price
        FROM Motorcycle_Parts mp
        JOIN Parts p ON mp.Part_ID = p.Part_ID
        JOIN Part_Retailers pr ON p.Part_ID = pr.Part_ID
        JOIN Retailers r ON pr.Retailer_ID = r.Retailer_ID
        WHERE mp.Motorcycle_ID = ?
    """
    results = conn.execute(parts_query, (motorcycle_id,)).fetchall()
    conn.close()

    # Build the response
    parts_with_retailers = []
    for row in results:
        parts_with_retailers.append({
            "Part_Name": row["Part_Name"],
            "Part_Type": row["Part_Type"],
            "Part_Attribute": row["Part_Attribute"],
            "Retailer_Name": row["Retailer_Name"],
            "Retailer_Website": row["Website_URL"],
            "Retailer_Price": row["Retailer_Price"],
        })

    return jsonify(parts_with_retailers)

@app.route('/')
def index():
    return send_from_directory('static', 'index.html')

@app.route('/<path:path>')
def send_static(path):
    return send_from_directory('static', path)

if __name__ == '__main__':
    app.run(debug=True)