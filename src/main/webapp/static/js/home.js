

(function () {
    const catBtns = document.querySelectorAll('#catBar .cat');
    const cards = document.querySelectorAll('#productGrid .card');
    const searchInput = document.getElementById('searchInput');

    function applyFilter() {
        const key = (searchInput?.value || '').trim().toLowerCase();
        const activeCat = document.querySelector('#catBar .cat.active')?.dataset.category || 'all';

        cards.forEach(c => {
            const catOk = (activeCat === 'all' || c.dataset.category === activeCat);
            const title = (c.dataset.title || '').toLowerCase();
            const textOk = (key === '' || title.includes(key));
            c.style.display = (catOk && textOk) ? '' : 'none';
        });
    }

    catBtns.forEach(btn => {
        btn.addEventListener('click', () => {
            catBtns.forEach(b => b.classList.remove('active'));
            btn.classList.add('active');
            applyFilter();
        });
    });

    if (searchInput) {
        searchInput.addEventListener('input', applyFilter);
    }





})();
/* =========================
   Hero 右侧图片轮播
========================= */
(function () {
    const slider = document.getElementById('heroSlider');
    if (!slider) return;

    const track = slider.querySelector('.hero-slider-track');
    const imgs = slider.querySelectorAll('.hero-img');
    const prevBtn = slider.querySelector('.prev');
    const nextBtn = slider.querySelector('.next');

    let index = 0;
    const total = imgs.length;
    const width = 420;

    function go(i) {
        index = (i + total) % total;
        track.style.transform = `translateX(${-index * width}px)`;
    }

    prevBtn.addEventListener('click', () => go(index - 1));
    nextBtn.addEventListener('click', () => go(index + 1));

    // 自动轮播
    setInterval(() => go(index + 1), 4000);
})();
