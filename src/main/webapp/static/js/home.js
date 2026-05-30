(function () {
    const searchInput = document.getElementById("searchInput");
    const cards = Array.from(document.querySelectorAll("[data-search-card]"));

    if (!searchInput || cards.length === 0) return;

    searchInput.addEventListener("input", function () {
        const key = this.value.trim().toLowerCase();
        cards.forEach(function (card) {
            const text = (card.getAttribute("data-title") || card.innerText || "").toLowerCase();
            card.style.display = !key || text.includes(key) ? "" : "none";
        });
    });
})();

(function () {
    const revealItems = Array.from(document.querySelectorAll(".card, .pl-card, .feature, .panel, .detail-media, .detail-info"));

    if (!("IntersectionObserver" in window) || revealItems.length === 0) return;

    revealItems.forEach(function (item) {
        item.style.opacity = "0";
        item.style.transform = "translateY(12px)";
    });

    const observer = new IntersectionObserver(function (entries) {
        entries.forEach(function (entry) {
            if (!entry.isIntersecting) return;
            entry.target.style.transition = "opacity .45s ease, transform .45s ease";
            entry.target.style.opacity = "1";
            entry.target.style.transform = "translateY(0)";
            observer.unobserve(entry.target);
        });
    }, { threshold: .12 });

    revealItems.forEach(function (item) {
        observer.observe(item);
    });
})();
