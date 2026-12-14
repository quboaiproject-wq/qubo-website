window.addEventListener("scroll", () => {
  const header = document.getElementById("navbar");
  if (header) header.classList.toggle("scrolled", window.scrollY > 24);
});
function toggleMenu() {
  document.getElementById("navLinks")?.classList.toggle("active");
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
  document.querySelectorAll("#navLinks a").forEach(link => {
    link.addEventListener("click", () => document.getElementById("navLinks")?.classList.remove("active"));
  });
});
