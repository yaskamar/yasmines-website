// Sticky header: show its bottom border once the page has scrolled.
const top = document.getElementById('top');
const onScroll = () => top.classList.toggle('scrolled', window.scrollY > 8);
window.addEventListener('scroll', onScroll, { passive: true });
onScroll();
