import sqlite3
import os

def init_db():
    # Get the directory of the current script
    current_dir = os.path.dirname(os.path.abspath(__file__))
    
    # Define paths
    db_path = os.path.join(current_dir, 'quiz_app.db')
    schema_path = os.path.join(current_dir, 'schema.sql')
    
    # Remove existing database if it exists
    if os.path.exists(db_path):
        os.remove(db_path)
        print(f"Removed existing database at {db_path}")
    
    # Create new database and execute schema
    try:
        # Connect to SQLite database (this will create it if it doesn't exist)
        conn = sqlite3.connect(db_path)
        cursor = conn.cursor()
        
        # Read schema file
        with open(schema_path, 'r') as schema_file:
            schema_script = schema_file.read()
        
        # Execute schema script
        cursor.executescript(schema_script)
        
        # Commit changes and close connection
        conn.commit()
        print(f"Successfully initialized database at {db_path}")
        
    except Exception as e:
        print(f"Error initializing database: {e}")
        if os.path.exists(db_path):
            os.remove(db_path)
        raise e
        
    finally:
        if conn:
            conn.close()

if __name__ == "__main__":
    init_db()
    print("Database initialization completed.")
