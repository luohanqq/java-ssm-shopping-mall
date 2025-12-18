// 轮播图逻辑
(function () {
    const carousel = document.getElementById("carousel");
    if (!carousel) return;

    const items = carousel.querySelectorAll(".carousel-item");
    const indicators = document.querySelectorAll(".indicator");
    const prevBtn = document.getElementById("prevBtn");
    const nextBtn = document.getElementById("nextBtn");

    let currentIndex = 0;
    let timer = null;

    function showSlide(index) {
        items.forEach((item, i) => {
            item.classList.toggle("active", i === index);
        });
        indicators.forEach((dot, i) => {
            dot.classList.toggle("active", i === index);
        });
        currentIndex = index;
    }

    function nextSlide() {
        let nextIndex = (currentIndex + 1) % items.length;
        showSlide(nextIndex);
    }

    function prevSlideFunc() {
        let prevIndex = (currentIndex - 1 + items.length) % items.length;
        showSlide(prevIndex);
    }

    // 自动切换
    function startAutoPlay() {
        stopAutoPlay();
        timer = setInterval(nextSlide, 3000); // 3 秒切换一次
    }

    function stopAutoPlay() {
        if (timer) {
            clearInterval(timer);
            timer = null;
        }
    }

    // 绑定左右按钮
    if (nextBtn) {
        nextBtn.addEventListener("click", function () {
            nextSlide();
            startAutoPlay();
        });
    }

    if (prevBtn) {
        prevBtn.addEventListener("click", function () {
            prevSlideFunc();
            startAutoPlay();
        });
    }

    // 指示点点击
    indicators.forEach((dot) => {
        dot.addEventListener("click", function () {
            const index = parseInt(this.getAttribute("data-index"), 10);
            showSlide(index);
            startAutoPlay();
        });
    });

    // 鼠标移入暂停，移出继续（PC）
    carousel.addEventListener("mouseenter", stopAutoPlay);
    carousel.addEventListener("mouseleave", startAutoPlay);

    // 初始化
    showSlide(0);
    startAutoPlay();
})();

// 分类导航高亮 & 商品过滤
(function () {
    const categoryNav = document.getElementById("categoryNav");
    const productList = document.getElementById("productList");

    if (!categoryNav || !productList) return;

    const categoryButtons = categoryNav.querySelectorAll(".category-item");
    const products = productList.querySelectorAll(".product-card");

    categoryButtons.forEach((btn) => {
        btn.addEventListener("click", function () {
            // 按钮高亮
            categoryButtons.forEach((b) => b.classList.remove("active"));
            this.classList.add("active");

            const category = this.getAttribute("data-category");

            // 商品过滤
            products.forEach((product) => {
                const productCategory = product.getAttribute("data-category");
                if (category === "all" || category === productCategory) {
                    product.style.display = "flex";
                } else {
                    product.style.display = "none";
                }
            });
        });
    });
})();

// 导航栏链接高亮（根据滚动位置）
(function () {
    const navLinks = document.querySelectorAll(".nav-link");
    const sections = [];

    navLinks.forEach((link) => {
        const href = link.getAttribute("href");
        if (href && href.startsWith("#")) {
            const section = document.querySelector(href);
            if (section) {
                sections.push({ link, section });
            }
        }

        // 点击平滑滚动 & 高亮
        link.addEventListener("click", function (e) {
            if (href && href.startsWith("#")) {
                e.preventDefault();
                document.querySelector(href).scrollIntoView({ behavior: "smooth" });
            }
        });
    });

    function onScroll() {
        const scrollPos = window.scrollY || window.pageYOffset;

        sections.forEach(({ link, section }) => {
            const rect = section.getBoundingClientRect();
            const top = rect.top + window.scrollY - 80; // 头部高度预留一点
            const bottom = top + section.offsetHeight;

            if (scrollPos >= top && scrollPos < bottom) {
                navLinks.forEach((l) => l.classList.remove("active"));
                link.classList.add("active");
            }
        });
    }

    window.addEventListener("scroll", onScroll);
})();

// 手机端菜单展开/收起
(function () {
    const menuToggle = document.getElementById("menuToggle");
    const nav = document.querySelector(".nav");
    if (!menuToggle || !nav) return;

    menuToggle.addEventListener("click", function () {
        nav.classList.toggle("show");
    });
})();
