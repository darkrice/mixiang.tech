// 目录开关：在页面渲染前读取读者的选择并给 <html> 打标记，避免刷新时目录先显示再消失。
// 必须放在 <head> 里同步执行；实际切换见 assets/js/toc-toggle.js。
(function () {
  try {
    if (localStorage.getItem("hextra-toc-hidden") === "1") {
      document.documentElement.classList.add("hextra-toc-hidden");
    }
  } catch (e) {
    /* localStorage 不可用（如隐私模式）时按默认显示目录 */
  }
})();
