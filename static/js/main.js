window.addEventListener("scroll", () => {
  const header = document.getElementById("navbar");
  if (header) header.classList.toggle("scrolled", window.scrollY > 24);
});
function toggleMenu() {
  const menu = document.getElementById("navLinks");
  const button = document.querySelector(".mobile-toggle");
  if (!menu || !button) return;
  const isOpen = menu.classList.toggle("active");
  button.setAttribute("aria-expanded", String(isOpen));
  button.setAttribute("aria-label", isOpen ? "Закрыть меню" : "Открыть меню");
  button.textContent = isOpen ? "×" : "☰";
  document.body.classList.toggle("menu-open", isOpen);
}
document.addEventListener("DOMContentLoaded", () => {
  const observer = new IntersectionObserver((entries) => {
    entries.forEach(entry => {
      if (entry.isIntersecting) {
        entry.target.classList.add("visible");
        observer.unobserve(entry.target);
      }
    });
  }, { threshold: 0.1 });
  document.querySelectorAll(".fade-in").forEach(el => observer.observe(el));
  const menu = document.getElementById("navLinks");
  const button = document.querySelector(".mobile-toggle");
  const closeMenu = () => {
    if (!menu || !button) return;
    menu.classList.remove("active");
    button.setAttribute("aria-expanded", "false");
    button.setAttribute("aria-label", "Открыть меню");
    button.textContent = "☰";
    document.body.classList.remove("menu-open");
  };
  document.querySelectorAll("#navLinks a").forEach(link => {
    link.addEventListener("click", closeMenu);
  });
  document.addEventListener("keydown", event => {
    if (event.key === "Escape") closeMenu();
  });
  window.addEventListener("resize", () => {
    if (window.innerWidth > 700) closeMenu();
  });
});
