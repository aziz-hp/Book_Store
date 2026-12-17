# Paper Trail Bookshop

A responsive, single-page bookstore with category shelves, search, a local shopping bag, preorder labeling, newsletter signup, and an admin book-entry panel. Open `index.html` to explore the demo. With no Supabase settings it stores demo books and bag contents in this browser.

## Connect Supabase

Supabase has a Free plan; create a project at [supabase.com](https://supabase.com), then:

1. Open the project SQL Editor and run [`supabase.sql`](supabase.sql).
2. Copy [`supabase-config.example.js`](supabase-config.example.js) to `supabase-config.js`, and fill in the Project URL and anon/public key from Project Settings → API.
3. Add `<script src="supabase-config.js"></script>` before the Supabase and `app.js` scripts in `index.html`.

The included client supports order submission and subscriber signup once connected. The storefront uses a browser-side admin entry panel; Supabase book writes require an authenticated account. For a public launch, add Supabase Auth sign-in and route payments through a trusted server/payment provider before accepting real payments. The checkout in this prototype records a pending order; it does not charge a card.
