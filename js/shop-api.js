const API_BASE = "";
const money = value => new Intl.NumberFormat("en-US").format(value) + " KGS";
let allProducts = [];
let cart = [];

async function api(path, options = {}) {
  const response = await fetch(API_BASE + path, {
    headers: { "Content-Type": "application/json", ...(options.headers || {}) },
    ...options
  });
  const data = await response.json();
  if (!response.ok) throw new Error(data.error || "Something went wrong. Please try again.");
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
  grid.innerHTML = products.map(product => `
    <article class="product-card">
      <div class="product-image">
        <img src="${product.image_url}" alt="${product.name}" loading="lazy">
        <span class="product-tag">${product.badge || product.category}</span>
        <button class="add-button" data-add="${product.id}" aria-label="Add ${product.name} to bag">+</button>
      </div>
      <div class="product-meta"><span class="product-name">${product.name}</span><span class="product-price">${money(product.price)}</span></div>
      <p class="product-category">${product.category} · ${product.available_sizes}</p>
    </article>`).join("");
  grid.querySelectorAll("[data-add]").forEach(button => button.addEventListener("click", () => addToCart(Number(button.dataset.add))));
}

async function loadProducts(category = "All") {
  const status = document.getElementById("shop-status");
  if (status) status.textContent = "Loading the collection…";
  try {
    allProducts = await api("/api/products");
    const filtered = category === "All" ? allProducts : allProducts.filter(item => item.category === category);
    renderProducts(filtered);
    if (status) status.textContent = `${filtered.length} pieces to make your own.`;
  } catch (error) {
    if (status) status.textContent = "The collection could not load. Please start the server and refresh.";
  }
}

function addToCart(id) {
  const product = allProducts.find(item => item.id === id);
  if (!product) return;
  const existing = cart.find(item => item.id === id);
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
  count.textContent = quantity;
  total.textContent = money(cart.reduce((sum, item) => sum + item.price * item.quantity, 0));
  items.innerHTML = cart.length ? cart.map(item => `
    <div class="cart-row"><img src="${item.image_url}" alt=""><div><strong>${item.name}</strong><small>${money(item.price)} · Qty: ${item.quantity}</small><small><button data-minus="${item.id}">−</button> <button data-plus="${item.id}">+</button></small></div><button data-remove="${item.id}" aria-label="Remove ${item.name}">×</button></div>`).join("") : '<p class="empty-cart">Your bag is waiting for something good.</p>';
  items.querySelectorAll("[data-minus]").forEach(button => button.addEventListener("click", () => changeQuantity(Number(button.dataset.minus), -1)));
  items.querySelectorAll("[data-plus]").forEach(button => button.addEventListener("click", () => changeQuantity(Number(button.dataset.plus), 1)));
  items.querySelectorAll("[data-remove]").forEach(button => button.addEventListener("click", () => { cart = cart.filter(item => item.id !== Number(button.dataset.remove)); renderCart(); }));
}

function changeQuantity(id, amount) {
  const item = cart.find(product => product.id === id);
  if (!item) return;
  item.quantity += amount;
  if (item.quantity <= 0) cart = cart.filter(product => product.id !== id);
  renderCart();
}

function setCartOpen(open) {
  const panel = document.getElementById("cart-panel");
  const scrim = document.getElementById("scrim");
  if (!panel || !scrim) return;
  panel.classList.toggle("open", open);
  panel.setAttribute("aria-hidden", String(!open));
  scrim.classList.toggle("show", open);
}

async function checkout() {
  if (!cart.length) return showToast("Your bag is empty");
  const email = window.prompt("Enter the email address you used to register:");
  if (!email) return;
  try {
    const result = await api("/api/orders", { method: "POST", body: JSON.stringify({ email, items: cart.map(item => ({ product_id: item.id, quantity: item.quantity })) }) });
    cart = [];
    renderCart();
    setCartOpen(false);
    showToast("Order #" + result.order_ids.join(", #") + " placed — thank you!");
  } catch (error) {
    showToast(error.message);
  }
}

document.addEventListener("DOMContentLoaded", () => {
  if (document.getElementById("product-grid")) {
    loadProducts();
    document.getElementById("category-filters").addEventListener("click", event => {
      const button = event.target.closest("[data-category]");
      if (!button) return;
      document.querySelectorAll(".filter").forEach(item => item.classList.toggle("active", item === button));
      loadProducts(button.dataset.category);
    });
    document.getElementById("cart-open").addEventListener("click", () => setCartOpen(true));
    document.getElementById("cart-close").addEventListener("click", () => setCartOpen(false));
    document.getElementById("scrim").addEventListener("click", () => setCartOpen(false));
    document.getElementById("checkout-button").addEventListener("click", checkout);
    document.getElementById("menu-toggle").addEventListener("click", () => document.querySelector(".main-nav").classList.toggle("open"));
    renderCart();
  }

  const form = document.getElementById("register-form");
  if (form) form.addEventListener("submit", async event => {
    event.preventDefault();
    const message = document.getElementById("register-message");
    const fields = new FormData(form);
    const payload = Object.fromEntries(fields.entries());
    try {
      const result = await api("/api/register", { method: "POST", body: JSON.stringify(payload) });
      message.className = "form-message";
      message.textContent = result.message + " You can now return to the shop.";
      form.reset();
    } catch (error) {
      message.className = "form-message error";
      message.textContent = error.message;
    }
  });
});