// 目录开关：点击按钮显示 / 隐藏文章右侧目录，并把选择保存到浏览器。
// 提前读取偏好的逻辑见 assets/js/head/toc-toggle.js。
document.addEventListener("DOMContentLoaded", function () {
  const KEY = "hextra-toc-hidden";
  const button = document.getElementById("hextra-toc-toggle");
  if (!button) return;
  const root = document.documentElement;
  const toc = document.querySelector(".hextra-toc");

  function sync() {
    const hidden = root.classList.contains("hextra-toc-hidden");
    button.setAttribute("aria-pressed", hidden ? "true" : "false");
    if (toc) toc.setAttribute("aria-hidden", hidden ? "true" : "false");
  }

  button.addEventListener("click", function () {
    const hidden = !root.classList.contains("hextra-toc-hidden");
    root.classList.toggle("hextra-toc-hidden", hidden);
    try {
      localStorage.setItem(KEY, hidden ? "1" : "0");
    } catch (e) {
      /* localStorage 不可用时仅对当前页面生效 */
    }
    sync();
  });

  sync();
});
