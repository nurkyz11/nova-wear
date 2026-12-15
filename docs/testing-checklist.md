# NOVA WEAR — testing checklist

Run these checks before submitting the project.

## Start the app

```bash
python -m pip install -r requirements.txt
python server.py
```

Open `http://127.0.0.1:5000`.

## Checks

- [ ] The homepage opens and shows the NOVA WEAR layout.
- [ ] The product collection loads from `GET /api/products`.
- [ ] Category filters show the correct products.
- [ ] Add-to-bag, quantity, remove and subtotal controls work.
- [ ] A new test account can be created from `register.html`.
- [ ] Registering the same email twice shows a clear error.
- [ ] A test order can be placed using the registered email.
- [ ] An order is saved in `orders` and stock decreases in `products`.
- [ ] The health endpoint returns a successful response at `/api/health`.
- [ ] The Excalidraw and dbdiagram.io screenshots are saved in `images/`.

Use test information only. The checkout is a classroom demonstration, not a real payment system.
