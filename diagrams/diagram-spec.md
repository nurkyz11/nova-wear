# NOVA WEAR — Excalidraw diagram specification

Create this diagram at https://excalidraw.com/ and save the screenshot as `images/diagram.png`.

Use exactly three boxes and four labelled arrows:

1. **Frontend** — `frontend/index.html`, `frontend/register.html`, `frontend/css/style.css`, `frontend/js/shop-api.js`
2. **Backend** — `backend/server.py`
3. **Database** — `backend/shop.db`, created from `backend/database.sql`

Arrow flow (make each arrow visible and label it exactly):

- Frontend → Backend: **request** (HTTP request from `frontend/js/shop-api.js`)
- Backend → Database: **SQL query** (SQLite query from `backend/server.py`)
- Database → Backend: **rows** (matching product/user/order records)
- Backend → Frontend: **response** (JSON response)

Suggested layout: Frontend on the left, Backend in the middle, Database on the right. Use arrows in both directions between adjacent boxes to show the complete request and response cycle.

The screenshot must be taken from the actual Excalidraw diagram and committed as `images/diagram.png`. Do not replace it with a text-only mockup.
