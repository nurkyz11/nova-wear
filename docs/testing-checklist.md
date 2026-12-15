# NOVA WEAR — testing checklist

Run these checks before submitting the project.

## Start the app

```bash
python -m pip install -r backend/requirements.txt
python backend/server.py
```

Open `http://127.0.0.1:5000`.

## Checks

- [x] Separate frontend, backend and local image assets.
- [x] Check the storefront at 375px and 1440px in Chromium.
- [x] Keep the bag when visiting registration.

- [x] The homepage opens and shows the NOVA WEAR layout.
- [x] The product collection loads from `GET /api/products`.
- [x] Category filters show the correct products.
- [x] Add-to-bag, quantity, remove and subtotal controls work.
- [x] A new test account can be created from `frontend/register.html`.
- [x] Registering the same email twice shows a clear error.
- [x] A test order can be placed using the registered email.
- [x] An order is saved in `orders` and stock decreases in `products`.
- [x] The health endpoint returns a successful response at `/api/health`.
- [x] Render local architecture and schema diagrams and capture desktop and mobile previews.
- [ ] The Excalidraw and dbdiagram.io screenshots are saved in `images/`.

Use test information only. The checkout is a classroom demonstration, not a real payment system.
