// Default titles for entries without a description (display only)
(function () {
  const app = document.getElementById("app");
  function fix() {
    app.querySelectorAll(".title-txt").forEach(function (e) {
      if (e.textContent !== t("بدون وصف")) return;
      e.textContent = e.parentNode.querySelector("small.in")
        ? (lang === "ar" ? "راتب" : "Salary")
        : t("مصروف");
    });
  }
  new MutationObserver(fix).observe(app, { childList: true, subtree: true });
  fix();
})();
