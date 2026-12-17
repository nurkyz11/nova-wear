import tempfile
import unittest
from pathlib import Path

from backend import server


class ShopApiTests(unittest.TestCase):
    def setUp(self):
        self.temp_dir = tempfile.TemporaryDirectory()
        self.original_database_path = server.DATABASE_PATH
        server.DATABASE_PATH = Path(self.temp_dir.name) / "test-shop.db"
        server.initialize_database()
        self.client = server.app.test_client()

    def tearDown(self):
        server.DATABASE_PATH = self.original_database_path
        self.temp_dir.cleanup()

    def register_test_user(self, email="test@example.com"):
        return self.client.post(
            "/api/register",
            json={
                "full_name": "Test Customer",
                "email": email,
                "password": "test-password-123",
            },
        )

    def test_homepage_and_product_list(self):
        with self.client.get("/") as page:
            self.assertEqual(page.status_code, 200)
        response = self.client.get("/api/products")
        self.assertEqual(response.status_code, 200)
        self.assertEqual(len(response.get_json()), 62)

    def test_registration_stores_password_hash(self):
        response = self.register_test_user()
        self.assertEqual(response.status_code, 201)

        with server.get_db() as connection:
            user = connection.execute(
                "SELECT email, password_hash FROM users WHERE email = ?",
                ("test@example.com",),
            ).fetchone()

        self.assertEqual(user["email"], "test@example.com")
        self.assertNotEqual(user["password_hash"], "test-password-123")
        self.assertTrue(user["password_hash"])

    def test_duplicate_email_is_rejected(self):
        self.assertEqual(self.register_test_user().status_code, 201)
        duplicate = self.register_test_user()
        self.assertEqual(duplicate.status_code, 409)

    def test_order_saves_and_reduces_stock(self):
        self.register_test_user()
        response = self.client.post(
            "/api/orders",
            json={
                "email": "test@example.com",
                "items": [{"product_id": 1, "quantity": 2}],
            },
        )
        self.assertEqual(response.status_code, 201)
        self.assertEqual(len(response.get_json()["order_ids"]), 1)

        with server.get_db() as connection:
            order_count = connection.execute(
                "SELECT COUNT(*) FROM orders"
            ).fetchone()[0]
            stock = connection.execute(
                "SELECT stock FROM products WHERE id = 1"
            ).fetchone()[0]

        self.assertEqual(order_count, 1)
        self.assertEqual(stock, 22)

    def test_invalid_order_does_not_create_order(self):
        self.register_test_user()
        response = self.client.post(
            "/api/orders",
            json={
                "email": "test@example.com",
                "items": [
                    {"product_id": 1, "quantity": 1},
                    {"product_id": 9999, "quantity": 1},
                ],
            },
        )
        self.assertEqual(response.status_code, 400)

        with server.get_db() as connection:
            order_count = connection.execute(
                "SELECT COUNT(*) FROM orders"
            ).fetchone()[0]
            stock = connection.execute(
                "SELECT stock FROM products WHERE id = 1"
            ).fetchone()[0]

        self.assertEqual(order_count, 0)
        self.assertEqual(stock, 24)

    def test_storefront_assets(self):
        products = self.client.get("/api/products").get_json()
        paths = ["/register.html", "/css/style.css", "/js/shop-api.js",
                 "/images/campaign.jpg", "/images/story.jpg"]
        for path in paths + [p["image_url"] for p in products]:
            with self.subTest(path=path), self.client.get(path) as response:
                self.assertEqual(response.status_code, 200)
                self.assertTrue(response.data)

    def test_health_endpoint(self):
        response = self.client.get("/api/health")
        self.assertEqual(response.status_code, 200)
        self.assertEqual(response.get_json()["database"], "connected")


if __name__ == "__main__":
    unittest.main()
