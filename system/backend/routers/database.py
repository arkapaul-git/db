from fastapi import APIRouter, HTTPException
from ..services.seed_service import SeedService
from ..core.database import query_one
from ..core.config import settings

router = APIRouter(prefix="/api/database", tags=["Database Maintenance"])

@router.get("/status")
def get_db_health():
    """Checks MySQL connection and returns table counts."""
    try:
        tables_res = query_one("""
            SELECT 
                (SELECT COUNT(*) FROM mall_users) as users,
                (SELECT COUNT(*) FROM hotel_bookings) as hotel_bookings,
                (SELECT COUNT(*) FROM ticket_bookings) as ticket_bookings,
                (SELECT COUNT(*) FROM mall_shopping_orders) as shopping_orders,
                (SELECT COUNT(*) FROM payment_transactions) as transactions,
                (SELECT COUNT(*) FROM privacy_audit_ground_truth) as ground_truth
        """)
        return {
            "status": "online",
            "host": f"{settings.DB_HOST}:{settings.DB_PORT}",
            "database": settings.DB_NAME,
            "counts": tables_res
        }
    except Exception as e:
        return {
            "status": "error",
            "message": str(e)
        }

@router.post("/reseed")
def trigger_database_reseed():
    """Reseeds the MySQL database with fresh multi-act DPIA benchmark data."""
    try:
        result = SeedService.reseed_database()
        return result
    except Exception as e:
        raise HTTPException(status_code=500, detail=str(e))
