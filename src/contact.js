import { supabase } from './supabase.js';

// "Let's talk" form: saves to public.contact_messages. Visitors can insert but never read.

const EMAIL = /^[^@\s]+@[^@\s]+\.[^@\s]+$/;
const FALLBACK_EMAIL = 'yaskamar@gmail.com';

export function initContactForm() {
  const form = document.getElementById('contact-form');
  if (!form) return;
  const status = form.querySelector('.fstatus');
  const button = form.querySelector('button[type="submit"]');

  const say = (text, isError = false) => {
    status.textContent = text;
    status.classList.toggle('err', isError);
  };

  form.addEventListener('input', (e) => e.target.removeAttribute('aria-invalid'));

  form.addEventListener('submit', async (e) => {
    e.preventDefault();
    const name = form.elements.name.value.trim();
    const email = form.elements.email.value.trim();
    const message = form.elements.message.value.trim();

    // Hidden "website" field: real people leave it empty, spam bots fill it in.
    if (form.elements.website.value) {
      form.reset();
      say('Thank you. Your message is on its way.');
      return;
    }

    const invalid = [];
    if (!name) invalid.push(form.elements.name);
    if (!EMAIL.test(email)) invalid.push(form.elements.email);
    if (!message) invalid.push(form.elements.message);
    if (invalid.length) {
      invalid.forEach((field) => field.setAttribute('aria-invalid', 'true'));
      invalid[0].focus();
      say('Please add your name, a valid email and a message.', true);
      return;
    }

    button.disabled = true;
    say('Sending…');
    const { error } = await supabase.from('contact_messages').insert({ name, email, message });
    button.disabled = false;

    if (error) {
      console.warn('Contact form not sent.', error.message);
      say(`Sorry, your message didn't send. Please try again, or email me at ${FALLBACK_EMAIL}.`, true);
      return;
    }
    form.reset();
    say("Thank you. Your message is on its way, and I'll get back to you.");
  });
}
