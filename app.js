document.addEventListener('DOMContentLoaded', () => {
  if (window.lucide) lucide.createIcons();

  const tabs = document.querySelectorAll('.tab');
  const rows = document.querySelectorAll('.command-row');

  tabs.forEach((tab) => {
    tab.addEventListener('click', () => {
      tabs.forEach((item) => {
        item.classList.remove('active');
        item.setAttribute('aria-selected', 'false');
      });
      tab.classList.add('active');
      tab.setAttribute('aria-selected', 'true');
      const selected = tab.dataset.tab;
      rows.forEach((row) => {
        row.style.display = selected === 'all' || row.dataset.category === selected
          ? 'grid'
          : 'none';
      });
    });
  });
});
