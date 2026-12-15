const API_BASE = "";
const money = (value) => new Intl.NumberFormat("en-US").format(value) + " KGS";
let allProducts = [];
let cart = [];

async function api(path, options = {}) {
  const response = await fetch(API_BASE + path, {
    headers: { "Content-Type": "application/json", ...(options.headers || {}) },
    ...options,
  });
  const data = await response.json();
  if (!response.ok)
    throw new Error(data.error || "Something went wrong. Please try again.");
  return data;
}

function showToast(message) {
  const toast = document.getElementById("toast");
  if (!toast) return;
  toast.textContent = message;
  toast.classList.add("show");
  window.setTimeout(() => toast.classList.remove("show"), 2400);
}

function renderProducts(products) {
  const grid = document.getElementById("product-grid");
  if (!grid) return;
  grid.innerHTML = products
    .map(
      (product) => `
    <article class="product-card">
      <div class="product-image">
        <img src="${product.image_url}" alt="${product.name}" loading="lazy">
        <span class="product-tag">${product.badge || product.category}</span>
        <button class="add-button" data-add="${product.id}" aria-label="Add ${product.name} to bag">+</button>
      </div>
      <div class="product-meta"><span class="product-name">${product.name}</span><span class="product-price">${money(product.price)}</span></div>
      <p class="product-category">${product.category} · ${product.available_sizes}</p>
    </article>`,
    )
    .join("");
  grid
    .querySelectorAll("[data-add]")
    .forEach((button) =>
      button.addEventListener("click", () =>
        addToCart(Number(button.dataset.add)),
      ),
    );
}

async function loadProducts(category = "All") {
  const status = document.getElementById("shop-status");
  if (status) status.textContent = "Loading the collection…";
  try {
    if (!allProducts.length) {
      allProducts = await api("/api/products");
      const saved = JSON.parse(sessionStorage.getItem("bag") || "{}");
      cart = allProducts
        .filter((p) => saved[p.id] > 0)
        .map((p) => ({
          ...p,
          quantity: Math.min(p.stock, 20, saved[p.id]),
        }));
      renderCart();
    }
    const filtered =
      category === "All"
        ? allProducts
        : allProducts.filter((item) => item.category === category);
    renderProducts(filtered);
    if (status)
      status.textContent = `${filtered.length} pieces to make your own.`;
  } catch (error) {
    if (status)
      status.textContent =
        "The collection could not load. Please start the server and refresh.";
  }
}

function addToCart(id) {
  const product = allProducts.find((item) => item.id === id);
  if (!product) return;
  const existing = cart.find((item) => item.id === id);
  if (existing && existing.quantity >= Math.min(20, product.stock))
    return showToast("Bag limit reached for this item");
  if (existing) existing.quantity += 1;
  else cart.push({ ...product, quantity: 1 });
  renderCart();
  showToast(product.name + " added to your bag");
}

function renderCart() {
  const count = document.getElementById("cart-count");
  const items = document.getElementById("cart-items");
  const total = document.getElementById("cart-total");
  if (!count || !items || !total) return;
  const quantity = cart.reduce((sum, item) => sum + item.quantity, 0);
  sessionStorage.setItem(
    "bag",
    JSON.stringify(Object.fromEntries(cart.map((p) => [p.id, p.quantity]))),
  );
  document.getElementById("checkout-button").disabled = !cart.length;
  count.textContent = quantity;
  total.textContent = money(
    cart.reduce((sum, item) => sum + item.price * item.quantity, 0),
  );
  items.innerHTML = cart.length
    ? cart
        .map(
          (item) => `
    <div class="cart-row"><img src="${item.image_url}" alt=""><div><strong>${item.name}</strong><small>${money(item.price)} · Qty: ${item.quantity}</small><small><button data-minus="${item.id}">−</button> <button data-plus="${item.id}">+</button></small></div><button data-remove="${item.id}" aria-label="Remove ${item.name}">×</button></div>`,
        )
        .join("")
    : '<p class="empty-cart">Your bag is waiting for something good.</p>';
  items
    .querySelectorAll("[data-minus]")
    .forEach((button) =>
      button.addEventListener("click", () =>
        changeQuantity(Number(button.dataset.minus), -1),
      ),
    );
  items
    .querySelectorAll("[data-plus]")
    .forEach((button) =>
      button.addEventListener("click", () =>
        changeQuantity(Number(button.dataset.plus), 1),
      ),
    );
  items.querySelectorAll("[data-remove]").forEach((button) =>
    button.addEventListener("click", () => {
      cart = cart.filter((item) => item.id !== Number(button.dataset.remove));
      renderCart();
    }),
  );
}

function changeQuantity(id, amount) {
  const item = cart.find((product) => product.id === id);
  if (!item) return;
  if (item.quantity + amount > Math.min(20, item.stock)) {
    document.getElementById("order-status").textContent =
      "Bag limit reached for this item";
    return;
  }
  document.getElementById("order-status").textContent = "";
  item.quantity += amount;
  if (item.quantity <= 0) cart = cart.filter((product) => product.id !== id);
  renderCart();
}

function setCartOpen(open) {
  const panel = document.getElementById("cart-panel");
  if (open) panel.showModal();
  else panel.close();
  panel.setAttribute("aria-hidden", String(!open));
}

async function checkout(event) {
  event.preventDefault();
  if (!cart.length) return;
  const email = document.getElementById("order-email").value;
  const form = event.currentTarget;
  const status = document.getElementById("order-status");
  if (form.dataset.busy) return;
  form.dataset.busy = "yes";
  document.getElementById("cart-items").inert = true;
  status.textContent = "Saving order…";
  try {
    const result = await api("/api/orders", {
      method: "POST",
      body: JSON.stringify({
        email,
        items: cart.map((item) => ({
          product_id: item.id,
          quantity: item.quantity,
        })),
      }),
    });
    status.textContent = "";
    cart = [];
    renderCart();
    setCartOpen(false);
    showToast(
      "Order #" + result.order_ids.join(", #") + " placed — thank you!",
    );
    allProducts = [];
    await loadProducts(
      document.querySelector(".filter.active").dataset.category,
    );
  } catch (error) {
    status.textContent = error.message;
  } finally {
    delete form.dataset.busy;
    document.getElementById("cart-items").inert = false;
  }
}

document.addEventListener("DOMContentLoaded", () => {
  if (document.getElementById("product-grid")) {
    loadProducts();
    document
      .getElementById("category-filters")
      .addEventListener("click", (event) => {
        const button = event.target.closest("[data-category]");
        if (!button) return;
        document
          .querySelectorAll(".filter")
          .forEach((item) => item.classList.toggle("active", item === button));
        loadProducts(button.dataset.category);
      });
    document
      .getElementById("cart-open")
      .addEventListener("click", () => setCartOpen(true));
    document
      .getElementById("cart-close")
      .addEventListener("click", () => setCartOpen(false));
    document.getElementById("checkout").addEventListener("submit", checkout);
    document
      .getElementById("menu-toggle")
      .addEventListener("click", () =>
        document.querySelector(".main-nav").classList.toggle("open"),
      );
  }

  const form = document.getElementById("register-form");
  if (form)
    form.addEventListener("submit", async (event) => {
      event.preventDefault();
      const message = document.getElementById("register-message");
      const fields = new FormData(form);
      const payload = Object.fromEntries(fields.entries());
      try {
        const result = await api("/api/register", {
          method: "POST",
          body: JSON.stringify(payload),
        });
        message.className = "form-message";
        message.textContent =
          result.message + " You can now return to the shop.";
        form.reset();
      } catch (error) {
        message.className = "form-message error";
        message.textContent = error.message;
      }
    });
});
