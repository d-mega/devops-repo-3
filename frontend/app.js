async function loadItems() {
  const listEl = document.getElementById("items-list");
  try {
    const res = await fetch("/api/items");
    if (!res.ok) {
      throw new Error(`HTTP ${res.status}`);
    }
    const items = await res.json();
    listEl.innerHTML = "";

    if (items.length === 0) {
      listEl.innerHTML = "<li>Список пуст</li>";
      return;
    }

    for (const item of items) {
      const li = document.createElement("li");
      li.textContent = `#${item.id}: ${item.name}`;
      listEl.appendChild(li);
    }
  } catch (err) {
    listEl.textContent = `Ошибка загрузки: ${err.message}`;
  }
}

loadItems();