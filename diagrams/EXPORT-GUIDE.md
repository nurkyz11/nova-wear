# NOVA WEAR diagrams — final export steps

The source files are prepared for the two required diagram tools:

- `nova-wear.excalidraw` — editable architecture diagram for https://excalidraw.com
- `nova-wear.dbml` — database diagram source for https://dbdiagram.io

## 1. Excalidraw architecture

1. Open https://excalidraw.com.
2. Choose **Open** (folder icon) → **Load from file**.
3. Select `diagrams/nova-wear.excalidraw` downloaded from this repository.
4. Check that the three boxes and four arrows are visible.
5. Export as PNG and save it in the repository as `images/diagram.png`.

The diagram contains exactly three main blocks: Frontend, Backend, Database. The four labelled arrows are Request, SQL query, Rows and Response.

## 2. dbdiagram.io database

1. Open https://dbdiagram.io.
2. Create a new diagram.
3. Open `diagrams/nova-wear.dbml` from this repository and copy its contents into the editor.
4. Confirm that the diagram shows exactly three tables: `products`, `users`, `orders`.
5. Confirm the two references from `orders` to `users` and `products`.
6. Export the diagram as PNG and save it in the repository as `images/database.png`.

The custom product column is `available_sizes`.

## Important

The editable source files are in the repository. The PNG files required by the assignment must be exported from the named websites so they are genuine screenshots/exports from those tools. Do not label a locally rendered image as a website screenshot.
