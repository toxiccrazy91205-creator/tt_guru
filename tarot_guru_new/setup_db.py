import asyncio
import aiomysql
import os

async def create_database():
    passwords_to_try = ["password", "", "root"]
    
    for pwd in passwords_to_try:
        try:
            print(f"Trying to connect to MySQL with user 'root' and password '{pwd}'...")
            conn = await aiomysql.connect(
                host='127.0.0.1', 
                port=3306, 
                user='root', 
                password=pwd, 
                autocommit=True
            )
            print("Successfully connected to MySQL!")
            
            async with conn.cursor() as cur:
                await cur.execute("CREATE DATABASE IF NOT EXISTS tarot_guru_db;")
                print("Database 'tarot_guru_db' created successfully.")
            conn.close()
            
            # Update .env file
            env_path = ".env"
            with open(env_path, "r") as f:
                content = f.read()
                
            # Replace password in the url string
            # OLD: mysql+aiomysql://root:password@localhost
            # NEW: mysql+aiomysql://root:{pwd}@localhost
            
            # We know the current .env has: mysql+aiomysql://root:password@localhost:3306/tarot_guru_db
            import re
            new_content = re.sub(r"root:.*?@localhost", f"root:{pwd}@localhost", content)
            
            with open(env_path, "w") as f:
                f.write(new_content)
                
            print(f"Updated .env file with the correct database password.")
            return True
            
        except Exception as e:
            print(f"Failed with password '{pwd}': {e}")
            
    print("\nCould not connect to MySQL. Please ensure your MySQL server is running on port 3306.")
    return False

if __name__ == "__main__":
    asyncio.run(create_database())
