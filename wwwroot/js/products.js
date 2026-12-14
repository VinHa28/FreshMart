// Load more at product page
(function () {
    const button = document.getElementById('load-more');
    if (!button) return;

    button.addEventListener('click', async function () {
        button.disabled = true;
        const url = new URL(button.dataset.url, window.location.origin);
        const page = Number(button.dataset.page);
        url.searchParams.set('page', page);

        try {
            const response = await fetch(url);
            if (!response.ok) throw new Error(response.status);

            const html = await response.text();
            document.getElementById('product-grid').insertAdjacentHTML('beforeend', html);
            // Đã nối thêm thì số trang đang chọn không còn đúng, ẩn phân trang đi
            document.getElementById('pagination')?.classList.add('d-none');
            if (page >= Number(button.dataset.total)) {
                button.remove();
                return;
            }
            button.dataset.page = page + 1;
        } catch {
            alert('Không tải được sản phẩm, vui lòng thử lại.');
        }
        button.disabled = false;
    })
})();