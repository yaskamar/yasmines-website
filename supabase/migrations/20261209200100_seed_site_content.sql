-- Seed the editable content with the text the site had on 2026-12-09 (copied from index.html).

insert into public.site_text (key, value, note) values
  ('hero_eyebrow',      $$Cairo, Egypt$$, 'Small label above the main heading'),
  ('hero_title',        $$I build from zero, with impact.$$, 'Main heading'),
  ('hero_lead',         $$12 years building agribusiness and aquaculture in Egypt. Now building what's next, and building with AI.$$, 'Intro line under the heading'),
  ('about_eyebrow',     $$About me$$, null),
  ('about_title',       $$Built on the ground, with the right people$$, null),
  ('about_p1',          $$I started my career in finance at HSBC. At Flat6Labs I pitched startups to investors and closed eight investment deals, then supported transactions at EquiCorp.$$, 'About, paragraph 1'),
  ('about_p2',          $$I've spent 12 years in agribusiness and aquaculture in Egypt. At Koudijs & Kapo Feed I built the fish feed business from the ground up, starting with a new factory and a dynamic team; it broke even in under 2 years, then grew to 30+ customer contracts a year with an average of USD 12M+ in annual revenue. Today I sit on the KKF and EJB boards. I also advise Ethical Seafood Research, and I'm building my next venture in integrated aquaculture and agriculture.$$, 'About, paragraph 2'),
  ('about_p3',          $$People who work with me know me for my passion, structure and for bringing the right people together to get things done. What drives me is impact I can measure, honest work, care for people and animals. I love learning by building. Ideally on the ground.$$, 'About, paragraph 3'),
  ('beliefs_title',     $$What I believe$$, null),
  ('built_title',       $$What I've built and led$$, null),
  ('recognition_title', $$Recognition$$, null),
  ('now_title',         $$What I'm building now$$, null),
  ('boards_title',      $$Boards and advisory$$, null),
  ('values_title',      $$What I stand for$$, null),
  ('contact_title',     $$Let's talk$$, null),
  ('contact_message',   $$Whether it's building something together or an idea in agrifood, I'd love to hear from you.$$, null);

insert into public.site_beliefs (position, quote) values
  (1, $$Family businesses drive our economy. They deserve real governance, transparency and continuity.$$),
  (2, $$We are custodians of the animals and fish we raise. How we treat them reflects our values.$$),
  (3, $$Sustainability has to be practical and measurable. No greenwashing.$$);

insert into public.site_built (position, icon, tone, title, body) values
  (1, 'sprout',  'g', $$A new business, built from within$$, $$As an intrapreneur inside the joint venture, I launched the fish feed business from zero and grew it into one of the company's main profit drivers.$$),
  (2, 'factory', 'g', $$A greenfield factory$$, $$I took the factory from feasibility study to launch and first orders, presenting the business case to the banks myself to raise its financing.$$),
  (3, 'compass', 'g', $$Leading the whole company$$, $$As Interim Managing Director, I led a 150-person business through a leadership transition while keeping commercial and operational targets on track.$$);

insert into public.site_recognition (position, year, description) values
  (1, '2018', $$Distinguished Young Alumni Award, American University in Cairo$$),
  (2, '2017', $$Selected for the African Women's Entrepreneurship Program, part of the US State Department's International Visitor Leadership Program$$),
  (3, '2016', $$Named among Egypt's Top 50 Most Influential Women by Amwal El Ghad, under the auspices of former Prime Minister Sherif Ismail$$);

insert into public.site_now (position, icon, tone, title, body, link_text, link_href) values
  (1, 'cycle', 'g', $$My next venture$$, $$I'm building my next venture in integrated aquaculture and agriculture. More to share soon.$$, $$Explore building together$$, 'mailto:yaskamar@gmail.com?subject=Building%20together'),
  (2, 'cpu',   'g', $$AI builder$$, $$I build AI agents, automated workflows and operating systems for how work gets done, using tools like Claude and ChatGPT. This website and the brand system behind it were made that way.$$, null, null);

insert into public.site_boards (position, icon, tone, name, role, body) values
  (1, 'factory', 'g', $$Koudijs & Kapo Feed$$, $$Advisor to the Board$$, $$Advising the company where I built the fish feed business.$$),
  (2, 'users',   'g', $$EJB$$, $$Egyptian Junior Business Association, Board member$$, $$Supporting young business owners through roundtables, mentorship and leadership learning days.$$),
  (3, 'tilapia', 'w', $$Ethical Seafood Research$$, $$Advisor$$, $$Helping smallholder and medium-sized farmers in Egypt put fish welfare into practice.$$);

insert into public.site_values (position, icon, tone, title, body, highlight) values
  (1, 'target', 'w', $$Impact$$, $$Results I can measure, not promises.$$, true),
  (2, 'shield', 'g', $$Integrity$$, $$Honest work, with claims I can back up.$$, false),
  (3, 'heart',  'g', $$Care$$, $$For the people I work with and the animals we raise.$$, false),
  (4, 'scale',  'g', $$Fairness$$, $$Fair to my team, my partners and myself.$$, false),
  (5, 'sprout', 'g', $$Learn by building$$, $$Every venture teaches me something I bring to the next.$$, false);
