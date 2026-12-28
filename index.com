<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Mall POS & Catalog — مول الخالدي</title>
  <style>
    :root {
      --bg: #0f172a;
      --card: #1e293b;
      --card-2: #0b1220;
      --text: #f8fafc;
      --muted: #94a3b8;
      --accent: #10b981;
      --accent-2: #3b82f6;
      --border: #334155;
      --danger: #ef4444;
      --warn: #f59e0b;
    }
    * { box-sizing: border-box; }
    body {
      margin: 0;
      font-family: system-ui, -apple-system, "Segoe UI", Roboto, sans-serif;
      background: var(--bg);
      color: var(--text);
      line-height: 1.6;
    }
    .marquee-wrap {
      background: linear-gradient(90deg, #065f46, #1d4ed8);
      color: #fff;
      padding: 10px 14px;
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 12px;
      font-weight: 600;
      font-size: 0.95rem;
      overflow: hidden;
    }
    .marquee-viewport {
      overflow: hidden;
      flex: 1;
      direction: ltr;
      position: relative;
    }
    .marquee-track {
      display: inline-block;
      white-space: nowrap;
      padding-left: 100%;
      animation: moveLTR 18s linear infinite;
    }
    .marquee-track.paused { animation-play-state: paused; }
    @keyframes moveLTR {
      0% { transform: translateX(-100%); }
      100% { transform: translateX(100vw); }
    }
    .container { max-width: 1180px; margin: 0 auto; padding: 16px; }
    header {
      display: flex;
      flex-wrap: wrap;
      gap: 10px;
      align-items: center;
      justify-content: space-between;
      margin-bottom: 16px;
      padding-bottom: 12px;
      border-bottom: 1px solid var(--border);
    }
    .brand h1 { margin: 0; font-size: 1.35rem; }
    .brand small { color: var(--muted); }
    .controls { display: flex; flex-wrap: wrap; gap: 8px; align-items: center; }
    button, select, input, textarea {
      background: var(--card);
      color: var(--text);
      border: 1px solid var(--border);
      border-radius: 8px;
      padding: 8px 12px;
      font-size: 0.92rem;
    }
    button { cursor: pointer; font-weight: 600; }
    button:disabled { opacity: 0.5; cursor: not-allowed; }
    button.primary { background: var(--accent); color: #052e16; border: none; }
    button.secondary { background: var(--accent-2); color: #fff; border: none; }
    button.danger { background: var(--danger); color: #fff; border: none; }
    button.warn { background: var(--warn); color: #111827; border: none; }
    button.small { padding: 4px 8px; font-size: 0.82rem; }
    .grid {
      display: grid;
      grid-template-columns: 2fr 1fr;
      gap: 16px;
    }
    @media (max-width: 860px) { .grid { grid-template-columns: 1fr; } }
    .catalog {
      display: grid;
      grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
      gap: 12px;
    }
    .card {
      background: var(--card);
      border: 1px solid var(--border);
      border-radius: 12px;
      padding: 14px;
      display: flex;
      flex-direction: column;
      justify-content: space-between;
      gap: 10px;
    }
    .dual-box {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 6px;
      margin-top: 8px;
    }
    .price-box {
      background: var(--card-2);
      border: 1px solid var(--border);
      border-radius: 8px;
      padding: 6px 8px;
      font-size: 0.82rem;
    }
    .price-box strong { display: block; color: #34d399; font-size: 0.95rem; }
    .panel {
      background: var(--card);
      border: 1px solid var(--border);
      border-radius: 12px;
      padding: 14px;
      margin-bottom: 14px;
    }
    .row { display: flex; justify-content: space-between; align-items: center; gap: 8px; margin: 6px 0; }
    .cart-item {
      border-top: 1px solid var(--border);
      padding: 8px 0;
      display: flex;
      flex-direction: column;
      gap: 6px;
    }
    .qty-controls { display: flex; align-items: center; gap: 6px; flex-wrap: wrap; }
    .muted { color: var(--muted); font-size: 0.88rem; }
    .hidden { display: none; }
    .ledger-item, .comment-item {
      border-top: 1px solid var(--border);
      padding-top: 10px;
      margin-top: 10px;
      font-size: 0.9rem;
    }
    .copy-box { display: flex; gap: 8px; align-items: center; margin-top: 8px; }
    .copy-box input { flex: 1; }
    .avatar {
      width: 38px;
      height: 38px;
      border-radius: 50%;
      object-fit: cover;
      border: 1px solid var(--border);
      background: var(--card-2);
    }
    .flex-gap { display: flex; gap: 8px; align-items: center; flex-wrap: wrap; }
    .reply-box {
      background: var(--card-2);
      border-right: 3px solid var(--accent);
      padding: 6px 10px;
      border-radius: 6px;
      margin-top: 6px;
      font-size: 0.85rem;
    }
    .badge {
      display: inline-block;
      padding: 2px 8px;
      border-radius: 999px;
      font-size: 0.78rem;
      background: var(--card-2);
      border: 1px solid var(--border);
    }
  </style>
</head>
<body>
  <div class="marquee-wrap" id="marqueeWrap">
    <div class="marquee-viewport">
      <div class="marquee-track" id="marqueeText">أهلاً بكم في مــول الخــالــدي — عروض فورية وفواتير سريعة</div>
    </div>
    <button type="button" id="toggleMarqueeBtn">إيقاف</button>
  </div>

  <div class="container">
    <header>
      <div class="brand">
        <h1 id="storeTitle">مــول الخــالدي — كتالوج ونقطة بيع</h1>
        <small id="storeSub">نظام فواتير وكاشير متكامل</small>
      </div>
      <div class="controls">
        <select id="langSelect" aria-label="Language">
          <option value="ar">العربية (RTL)</option>
          <option value="en">English (LTR)</option>
        </select>
        <select id="currencySelect" aria-label="Currency">
          <option value="SYP_OLD">العملة القديمة (أساس)</option>
          <option value="SYP_NEW">ل.س جديدة</option>
          <option value="USD">USD ($)</option>
        </select>
        <span class="badge" id="roleBadge">زائر</span>
        <button type="button" id="authBtn">دخول الإدارة</button>
        <button type="button" id="forgotPinBtn">نسيت كلمة السر</button>
      </div>
    </header>

    <div class="grid">
      <section>
        <div class="catalog" id="catalog"></div>

        <div class="panel" style="margin-top:16px;">
          <div class="row">
            <h3>التقييمات والملاحظات والدردشة</h3>
            <span class="badge" id="chatStatusBadge">الدردشة مفتوحة</span>
          </div>

          <div id="chatClosedNotice" class="muted hidden">
            قام صاحب المتجر بإيقاف الدردشة مؤقتاً. يمكنك قراءة الآراء السابقة فقط.
          </div>

          <form id="feedbackForm">
            <div class="flex-gap" style="margin-bottom:8px;">
              <img id="userAvatarPreview" class="avatar" alt="صورة البروفايل" src="" />
              <input type="text" id="reviewerName" placeholder="اسمك" required style="flex:1;min-width:140px;" />
              <select id="ratingSelect" aria-label="التقييم">
                <option value="5">★★★★★ (5)</option>
                <option value="4">★★★★☆ (4)</option>
                <option value="3">★★★☆☆ (3)</option>
                <option value="2">★★☆☆☆ (2)</option>
                <option value="1">★☆☆☆☆ (1)</option>
              </select>
            </div>
            <div class="flex-gap" style="margin-bottom:8px;">
              <input type="url" id="avatarUrlInput" placeholder="رابط صورة البروفايل (اختياري)" style="flex:1;min-width:180px;" />
              <input type="file" id="avatarFileInput" accept="image/*" style="max-width:220px;" />
            </div>
            <textarea id="feedbackText" rows="2" placeholder="اكتب ملاحظتك أو رأيك حول المتجر..." style="width:100%;margin-bottom:8px;" required></textarea>
            <button type="submit" class="primary" id="submitFeedbackBtn">إرسال التقييم والملاحظة</button>
          </form>

          <div id="feedbackList"></div>
        </div>
      </section>

      <aside>
        <div class="panel">
          <div class="row">
            <h3>الفاتورة الحالية</h3>
            <button type="button" class="danger small" id="clearCartBtn">إفراغ السلة</button>
          </div>
          <div id="cartItems" class="muted">السلة فارغة</div>

          <div class="row">
            <span>الاستلام:</span>
            <select id="fulfillmentSelect">
              <option value="pickup">استلام من المتجر (0)</option>
              <option value="delivery">توصيل مدفوع (+1500 قديمة)</option>
            </select>
          </div>
          <input type="text" id="customerLoc" placeholder="العنوان / الحي (للتوصيل)" style="width:100%;margin-top:6px;" />

          <div class="dual-box">
            <div class="price-box">
              <span class="muted" id="oldTotalLabel">إجمالي العملة القديمة</span>
              <strong id="totalOldPrice">0</strong>
            </div>
            <div class="price-box">
              <span class="muted" id="newTotalLabel">إجمالي العملة الجديدة</span>
              <strong id="totalNewPrice">0</strong>
            </div>
          </div>

          <button type="button" class="primary" id="checkoutBtn" style="width:100%;margin-top:8px;">إتمام الفاتورة</button>

          <div class="copy-box">
            <input type="text" id="shamCashCode" value="SHAM-CASH-000000" readonly />
            <button type="button" class="secondary" id="copyShamBtn">نسخ Sham Cash</button>
          </div>
        </div>

        <div class="panel hidden" id="posAdminPanel">
          <h3>لوحة الكاشير والإدارة</h3>

          <div id="admin-users-panel" style="margin-bottom:12px;">
            <h4>إعدادات الحساب والرسالة المتحركة</h4>
            <input type="email" id="ownerEmailInput" placeholder="بريد صاحب المتجر" style="width:100%;margin-bottom:6px;" />
            <input type="tel" id="ownerPhoneInput" placeholder="رقم الجوال (SMS)" style="width:100%;margin-bottom:6px;" />
            <input type="password" id="newPinInput" placeholder="كلمة سر / PIN جديدة (4 أرقام فأكثر)" style="width:100%;margin-bottom:6px;" />
            <input type="text" id="customMarqueeInput" placeholder="نص رسالة الترحيب المتحركة" style="width:100%;margin-bottom:6px;" />
            <input type="number" id="divisorInput" placeholder="معامل التحويل (الافتراضي 100)" style="width:100%;margin-bottom:6px;" />
            <input type="url" id="resetWebhookInput" placeholder="رابط Webhook / EmailJS (اختياري)" style="width:100%;margin-bottom:6px;" />
            <div class="flex-gap">
              <button type="button" class="secondary" id="saveSettingsBtn">حفظ الإعدادات</button>
              <button type="button" class="warn" id="toggleChatBtn">إيقاف/فتح الدردشة</button>
            </div>
          </div>

          <h4>إضافة منتج</h4>
          <input type="text" id="newProdName" placeholder="اسم المنتج" style="width:100%;margin-bottom:6px;" />
          <input type="number" id="newProdPrice" data-perm="price-edit" placeholder="السعر (بالعملة القديمة)" style="width:100%;margin-bottom:6px;" />
          <button type="button" class="secondary" id="addProdBtn" data-perm="price-edit" style="width:100%;">إضافة منتج</button>

          <div class="controls" style="margin-top:10px;">
            <button type="button" id="exportJsonBtn" data-perm="export-reset">تصدير JSON</button>
            <button type="button" id="logoutBtn" class="danger">خروج</button>
          </div>

          <h4 style="margin-top:12px;">سجل المبيعات</h4>
          <div id="salesLedger"></div>
        </div>
      </aside>
    </div>
  </div>

  <script>
    const FX_CONFIG = {
      oldLabel: "العملة القديمة",
      newLabel: "العملة الجديدة",
      divisor: Number(localStorage.getItem("pos_divisor") || 100) || 100
    };
    const USD_RATE_FROM_NEW = 130;

    const DEFAULT_AVATAR = "data:image/svg+xml;utf8," + encodeURIComponent(
      `<svg xmlns="http://www.w3.org/2000/svg" width="64" height="64"><rect width="64" height="64" rx="32" fill="#334155"/><circle cx="32" cy="24" r="11" fill="#cbd5e1"/><path d="M12 56c3-11 13-17 20-17s17 6 20 17" fill="#cbd5e1"/></svg>`
    );

    const $ = (id) => document.getElementById(id);

    async function hashPin(pin, salt = "anteek_pos_v1") {
      const data = new TextEncoder().encode(`${salt}:${pin}`);
      const buf = await crypto.subtle.digest("SHA-256", data);
      return Array.from(new Uint8Array(buf)).map(b => b.toString(16).padStart(2, "0")).join("");
    }

    const state = {
      lang: (navigator.language || "ar").toLowerCase().startsWith("en") ? "en" : "ar",
      currency: "SYP_OLD",
      role: "guest", // guest | supervisor | admin
      marqueePaused: false,
      uploadedAvatar: "",
      settings: JSON.parse(localStorage.getItem("pos_settings") || "null") || {
        email: "",
        phone: "",
        pinHash: "", // يتم تهيئته لأول مرة إلى 1234
        marqueeText: "أهلاً بكم في مــول الخــالــدي — عروض فورية وفواتير سريعة",
        divisor: 100,
        chatOpen: true,
        resetWebhook: ""
      },
      products: JSON.parse(localStorage.getItem("pos_products") || "null") || [
        { id: 1, name: "باقة إلكترونيات أساسية", price: 12000 },
        { id: 2, name: "طقم تغليف وتجهيز متجر", price: 8500 },
        { id: 3, name: "وحدة عرض منتجات", price: 24000 }
      ],
      cart: [],
      sales: JSON.parse(localStorage.getItem("pos_sales") || "[]"),
      feedback: JSON.parse(localStorage.getItem("pos_feedback") || "[]")
    };

    function toNewCurrency(oldAmount) {
      return oldAmount / (state.settings.divisor || FX_CONFIG.divisor || 100);
    }

    function formatOld(oldAmount) {
      return Number(oldAmount || 0).toLocaleString("en-US") + " " + FX_CONFIG.oldLabel;
    }

    function formatNew(oldAmount) {
      return toNewCurrency(oldAmount).toLocaleString("en-US", { maximumFractionDigits: 2 }) + " " + FX_CONFIG.newLabel;
    }

    function formatMoney(oldAmount) {
      if (state.currency === "USD") {
        return "$" + (toNewCurrency(oldAmount) / USD_RATE_FROM_NEW).toFixed(2);
      }
      if (state.currency === "SYP_NEW") return formatNew(oldAmount);
      return formatOld(oldAmount);
    }

    function applyRolePermissions() {
      const sessionUser = { role: state.role };
      const isAdmin = sessionUser.role === "admin";
      const canEditPrices = sessionUser.role === "admin" || sessionUser.role === "supervisor";
      const panel = $("admin-users-panel");
      if (panel) panel.style.display = isAdmin ? "block" : "none";
      document.querySelectorAll("[data-perm='export-reset']").forEach(el => {
        el.style.display = isAdmin ? "" : "none";
      });
      document.querySelectorAll("[data-perm='price-edit']").forEach(el => {
        el.disabled = !canEditPrices;
      });
      $("roleBadge").textContent = isAdmin ? "مدير" : (canEditPrices ? "مشرف" : "زائر");
    }

    function applyLang() {
      const isEn = state.lang === "en";
      document.documentElement.lang = state.lang;
      document.documentElement.dir = isEn ? "ltr" : "rtl";
      $("langSelect").value = state.lang;
      $("storeTitle").textContent = isEn ? "Alanteek Mall — Catalog & POS" : "مــول الخـالدي — كتالوج ونقطة بيع";
      $("storeSub").textContent = isEn ? "Invoice & cashier workspace" : "نظام فواتير وكاشير متكامل";
      $("customerLoc").placeholder = isEn ? "Delivery address / district" : "العنوان / الحي (للتوصيل)";
      $("checkoutBtn").textContent = isEn ? "Complete Invoice" : "إتمام الفاتورة";
    }

    function renderMarquee() {
      $("marqueeText").textContent = state.settings.marqueeText;
      $("marqueeText").classList.toggle("paused", state.marqueePaused);
      $("toggleMarqueeBtn").textContent = state.marqueePaused ? "تشغيل" : "إيقاف";
    }

    function renderCatalog() {
      const el = $("catalog");
      el.innerHTML = "";
      state.products.forEach((p) => {
        const div = document.createElement("div");
        div.className = "card";
        div.innerHTML = `
          <div>
            <strong>${p.name}</strong>
            <div class="dual-box">
              <div class="price-box"><span class="muted">${FX_CONFIG.oldLabel}</span><strong>${formatOld(p.price)}</strong></div>
              <div class="price-box"><span class="muted">${FX_CONFIG.newLabel}</span><strong>${formatNew(p.price)}</strong></div>
            </div>
          </div>
          <button type="button" class="primary" onclick="addToCart(${p.id})">إضافة للفاتورة</button>
        `;
        el.appendChild(div);
      });
    }

    window.addToCart = function(id) {
      const prod = state.products.find((x) => x.id === id);
      if (!prod) return;
      const existing = state.cart.find((x) => x.id === id);
      if (existing) existing.qty += 1;
      else state.cart.push({ ...prod, qty: 1 });
      renderCart();
    };

    window.changeCartQty = function(id, delta) {
      const item = state.cart.find((x) => x.id === id);
      if (!item) return;
      item.qty += delta;
      if (item.qty <= 0) {
        removeCartItem(id);
      } else {
        renderCart();
      }
    };

    function removeCartItem(productId) {
      state.cart = state.cart.filter(item => item.id !== productId);
      renderCart();
    }
    window.removeCartItem = removeCartItem;

    function clearCart() {
      state.cart = [];
      renderCart();
    }

    function calcCartTotals() {
      const subtotal = state.cart.reduce((sum, item) => sum + (Number(item.price) || 0) * (Number(item.qty) || 1), 0);
      const delivery = $("fulfillmentSelect").value === "delivery" ? 1500 : 0;
      const oldTotal = subtotal + delivery;
      const newTotal = oldTotal / (state.settings.divisor || FX_CONFIG.divisor || 100);
      return { oldTotal, newTotal };
    }

    function renderCart() {
      const el = $("cartItems");
      if (!state.cart.length) {
        el.textContent = "السلة فارغة";
      } else {
        el.innerHTML = state.cart.map((i) => `
          <div class="cart-item">
            <div class="row">
              <strong>${i.name}</strong>
              <span>${formatMoney(i.price * i.qty)}</span>
            </div>
            <div class="qty-controls">
              <button type="button" class="small" onclick="changeCartQty(${i.id}, -1)">-</button>
              <span>${i.qty}</span>
              <button type="button" class="small" onclick="changeCartQty(${i.id}, 1)">+</button>
              <button type="button" class="danger small" onclick="removeCartItem(${i.id})">حذف</button>
            </div>
          </div>
        `).join("");
      }
      const { oldTotal, newTotal } = calcCartTotals();
      $("totalOldPrice").textContent = oldTotal.toLocaleString("en-US") + " " + FX_CONFIG.oldLabel;
      $("totalNewPrice").textContent = newTotal.toLocaleString("en-US", { maximumFractionDigits: 2 }) + " " + FX_CONFIG.newLabel;
    }

    function renderLedger() {
      const el = $("salesLedger");
      if (!state.sales.length) {
        el.innerHTML = '<div class="muted">لا توجد فواتير محفوظة بعد.</div>';
        return;
      }
      el.innerHTML = state.sales.slice().reverse().map((s) => `
        <div class="ledger-item">
          <div><strong>#${s.id}</strong> — ${formatMoney(s.total)}</div>
          <div class="muted">${s.fulfillment} | ${s.location || "-"} | ${s.date}</div>
        </div>
      `).join("");
    }

    function renderFeedback() {
      const isOpen = state.settings.chatOpen !== false;
      $("chatStatusBadge").textContent = isOpen ? "الدردشة مفتوحة" : "الدردشة متوقفة";
      $("chatClosedNotice").classList.toggle("hidden", isOpen);
      $("feedbackForm").classList.toggle("hidden", !isOpen);

      const list = $("feedbackList");
      if (!state.feedback.length) {
        list.innerHTML = '<div class="muted" style="margin-top:10px;">لا توجد ملاحظات أو تقييمات بعد.</div>';
        return;
      }
      const canModerate = state.role === "admin" || state.role === "supervisor";
      list.innerHTML = state.feedback.slice().reverse().map((item) => {
        const stars = "★".repeat(item.rating) + "☆".repeat(5 - item.rating);
        return `
          <div class="comment-item">
            <div class="flex-gap">
              <img class="avatar" src="${item.avatar || DEFAULT_AVATAR}" alt="${item.name}" />
              <div>
                <strong>${item.name}</strong>
                <div class="muted">${stars} — ${item.date}</div>
              </div>
            </div>
            <p style="margin:6px 0;">${item.text}</p>
            <div class="flex-gap">
              <button type="button" class="small" onclick="rateComment('${item.id}', 1)">👍 مفيد (${item.likes || 0})</button>
              <button type="button" class="small" onclick="rateComment('${item.id}', -1)">👎 (${item.dislikes || 0})</button>
              ${canModerate ? `<button type="button" class="small secondary" onclick="replyComment('${item.id}')">رد الإدارة</button>` : ""}
            </div>
            ${item.adminReply ? `<div class="reply-box"><strong>رد الإدارة:</strong> ${item.adminReply}</div>` : ""}
          </div>
        `;
      }).join("");
    }

    window.rateComment = function(id, delta) {
      const target = state.feedback.find(f => f.id === id);
      if (!target) return;
      if (delta > 0) target.likes = (target.likes || 0) + 1;
      else target.dislikes = (target.dislikes || 0) + 1;
      localStorage.setItem("pos_feedback", JSON.stringify(state.feedback));
      renderFeedback();
    };

    window.replyComment = function(id) {
      const target = state.feedback.find(f => f.id === id);
      if (!target) return;
      const reply = prompt("اكتب رد الإدارة على التعليق:", target.adminReply || "");
      if (reply === null) return;
      target.adminReply = reply.trim();
      localStorage.setItem("pos_feedback", JSON.stringify(state.feedback));
      renderFeedback();
    };

    function saveSettings() {
      localStorage.setItem("pos_settings", JSON.stringify(state.settings));
      localStorage.setItem("pos_divisor", String(state.settings.divisor));
    }

    async function initDefaultPin() {
      if (!state.settings.pinHash) {
        state.settings.pinHash = await hashPin("1234");
        saveSettings();
      }
    }

    $("langSelect").addEventListener("change", (e) => { state.lang = e.target.value; applyLang(); });
    $("currencySelect").addEventListener("change", (e) => { state.currency = e.target.value; renderCatalog(); renderCart(); renderLedger(); });
    $("fulfillmentSelect").addEventListener("change", renderCart);
    $("clearCartBtn").addEventListener("click", clearCart);

    $("authBtn").addEventListener("click", async () => {
      await initDefaultPin();
      const pin = prompt("أدخل رمز الإدارة/الكاشير (الافتراضي 1234):");
      if (pin === null) return;
      const hashed = await hashPin(pin.trim());
      if (hashed === state.settings.pinHash) {
        state.role = "admin";
        $("posAdminPanel").classList.remove("hidden");
        $("ownerEmailInput").value = state.settings.email || "";
        $("ownerPhoneInput").value = state.settings.phone || "";
        $("customMarqueeInput").value = state.settings.marqueeText || "";
        $("divisorInput").value = state.settings.divisor || 100;
        $("resetWebhookInput").value = state.settings.resetWebhook || "";
        applyRolePermissions();
        renderLedger();
        renderFeedback();
      } else {
        alert("رمز الدخول غير صحيح.");
      }
    });

    $("forgotPinBtn").addEventListener("click", async () => {
      const target = prompt("أدخل البريد الإلكتروني أو رقم الجوال المسجل لاستعادة كلمة السر:");
      if (!target) return;
      const code = String(Math.floor(100000 + Math.random() * 900000));
      if (state.settings.resetWebhook) {
        try {
          await fetch(state.settings.resetWebhook, {
            method: "POST",
            headers: { "Content-Type": "application/json" },
            body: JSON.stringify({ contact: target.trim(), code, email: state.settings.email, phone: state.settings.phone })
          });
          alert("تم إرسال طلب الاستعادة إلى الخدمة المرتبطة.");
        } catch {
          alert("تعذر الوصول للخدمة الخارجية؛ رمز الاستعادة المحلي: " + code);
        }
      } else {
        alert("تنبيه: إرسال بريد/SMS حقيقي يحتاج ربط Webhook أو EmailJS. رمز الاستعادة المؤقت: " + code);
      }
      const entered = prompt("أدخل رمز الاستعادة لتعيين كلمة سر جديدة:");
      if (entered && entered.trim() === code) {
        const nextPin = prompt("أدخل كلمة السر الجديدة:");
        if (nextPin && nextPin.trim().length >= 4) {
          state.settings.pinHash = await hashPin(nextPin.trim());
          saveSettings();
          alert("تم تحديث كلمة السر بنجاح.");
        }
      }
    });

    $("saveSettingsBtn").addEventListener("click", async () => {
      state.settings.email = $("ownerEmailInput").value.trim();
      state.settings.phone = $("ownerPhoneInput").value.trim();
      state.settings.marqueeText = $("customMarqueeInput").value.trim() || state.settings.marqueeText;
      state.settings.divisor = Number($("divisorInput").value) || 100;
      state.settings.resetWebhook = $("resetWebhookInput").value.trim();
      const newPin = $("newPinInput").value.trim();
      if (newPin) {
        if (newPin.length < 4) return alert("كلمة السر يجب أن تكون 4 أحرف/أرقام على الأقل.");
        state.settings.pinHash = await hashPin(newPin);
        $("newPinInput").value = "";
      }
      saveSettings();
      renderMarquee();
      renderCatalog();
      renderCart();
      alert("تم حفظ الإعدادات.");
    });

    $("toggleChatBtn").addEventListener("click", () => {
      state.settings.chatOpen = state.settings.chatOpen === false ? true : false;
      saveSettings();
      renderFeedback();
    });

    $("logoutBtn").addEventListener("click", () => {
      state.role = "guest";
      $("posAdminPanel").classList.add("hidden");
      applyRolePermissions();
      renderFeedback();
    });

    $("addProdBtn").addEventListener("click", () => {
      const name = $("newProdName").value.trim();
      const price = Number($("newProdPrice").value);
      if (!name || !price || price <= 0) return;
      state.products.push({ id: Date.now(), name, price });
      localStorage.setItem("pos_products", JSON.stringify(state.products));
      $("newProdName").value = "";
      $("newProdPrice").value = "";
      renderCatalog();
    });

    $("checkoutBtn").addEventListener("click", () => {
      if (!state.cart.length) return alert("أضف منتجاً واحداً على الأقل.");
      const { oldTotal } = calcCartTotals();
      const sale = {
        id: Math.floor(100000 + Math.random() * 900000),
        total: oldTotal,
        fulfillment: $("fulfillmentSelect").value,
        location: $("customerLoc").value.trim(),
        date: new Date().toLocaleString()
      };
      state.sales.push(sale);
      localStorage.setItem("pos_sales", JSON.stringify(state.sales));
      clearCart();
      $("customerLoc").value = "";
      renderLedger();
      alert("تم حفظ الفاتورة #" + sale.id);
    });

    $("copyShamBtn").addEventListener("click", async () => {
      try {
        await navigator.clipboard.writeText($("shamCashCode").value);
        alert("تم نسخ رمز Sham Cash.");
      } catch {
        $("shamCashCode").select();
        document.execCommand("copy");
      }
    });

    $("exportJsonBtn").addEventListener("click", () => {
      const blob = new Blob([JSON.stringify({ products: state.products, sales: state.sales, feedback: state.feedback }, null, 2)], { type: "application/json" });
      const url = URL.createObjectURL(blob);
      const a = document.createElement("a");
      a.href = url;
      a.download = "mall-pos-backup.json";
      a.click();
      URL.revokeObjectURL(url);
    });

    $("toggleMarqueeBtn").addEventListener("click", () => {
      state.marqueePaused = !state.marqueePaused;
      renderMarquee();
    });

    $("avatarFileInput").addEventListener("change", (e) => {
      const file = e.target.files?.[0];
      if (!file) return;
      const reader = new FileReader();
      reader.onload = () => {
        state.uploadedAvatar = String(reader.result || "");
        $("userAvatarPreview").src = state.uploadedAvatar || DEFAULT_AVATAR;
      };
      reader.readAsDataURL(file);
    });

    $("avatarUrlInput").addEventListener("input", (e) => {
      $("userAvatarPreview").src = e.target.value.trim() || state.uploadedAvatar || DEFAULT_AVATAR;
    });

    $("feedbackForm").addEventListener("submit", (e) => {
      e.preventDefault();
      if (state.settings.chatOpen === false) return alert("الدردشة متوقفة حالياً.");
      const name = $("reviewerName").value.trim();
      const text = $("feedbackText").value.trim();
      const rating = Number($("ratingSelect").value) || 5;
      const avatar = $("avatarUrlInput").value.trim() || state.uploadedAvatar || DEFAULT_AVATAR;
      if (!name || !text) return;
      state.feedback.push({
        id: String(Date.now()),
        name,
        rating,
        text,
        avatar,
        likes: 0,
        dislikes: 0,
        adminReply: "",
        date: new Date().toLocaleString()
      });
      localStorage.setItem("pos_feedback", JSON.stringify(state.feedback));
      $("feedbackText").value = "";
      renderFeedback();
    });

    $("userAvatarPreview").src = DEFAULT_AVATAR;
    initDefaultPin();
    applyLang();
    applyRolePermissions();
    renderMarquee();
    renderCatalog();
    renderCart();
    renderFeedback();
  </script>
</body>
</html>
