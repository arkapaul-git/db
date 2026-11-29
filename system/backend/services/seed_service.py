import os
import sys
from ..core.config import settings

class SeedService:
    @staticmethod
    def reseed_database() -> dict:
        """Invokes Database/seed_data.py to reset and repopulate the MySQL database."""
        # Find path to Database/seed_data.py
        base_dir = os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))))
        db_seeder_path = os.path.join(base_dir, "Database", "seed_data.py")
        
        if not os.path.exists(db_seeder_path):
            raise FileNotFoundError(f"Seeder script not found at {db_seeder_path}")
            
        # Execute seed module
        sys.path.insert(0, os.path.dirname(db_seeder_path))
        import seed_data
        
        conn = seed_data.get_connection(include_db=True)
        seed_data.init_schema(conn)
        seed_data.seed_benchmark_dataset(conn)
        conn.close()
        
        return {
            "status": "success",
            "message": "MySQL database has been fully re-seeded with multi-act DPIA benchmark test cases.",
            "database": settings.DB_NAME,
            "host": f"{settings.DB_HOST}:{settings.DB_PORT}"
        }
