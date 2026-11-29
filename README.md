# YSSE Main Portal

A multi-page React portal for **YSSE (Youth Stage for Skills & Empowerment)** — "Stage of Innovation."

**Week 8 update:** the Week 7 multi-page portal has been restyled with **Tailwind CSS** as the primary styling solution. All previous per-component CSS files were removed and replaced with Tailwind utility classes, a custom Tailwind theme, and reusable styled components. The site is fully responsive across desktop, tablet, and mobile, and all Week 7 functionality (routing, filtering, dynamic program pages, form validation) is preserved.

## Project Description

The YSSE Main Portal showcases the organisation's mission, programs, notices, and events across **Home, About, Notices, Programs, Program Details, and Contact** pages, plus a custom 404 page. It uses React Router for navigation, a shared layout with a responsive navbar and footer, and Tailwind CSS for all styling.

## Technologies Used

- **React 19** — functional components and hooks
- **Vite** — build tool and dev server
- **Tailwind CSS v4** (via the official `@tailwindcss/vite` plugin) — utility-first styling
- **React Router DOM** — multi-page routing, `useParams`, `useSearchParams`, `NavLink`, `Outlet`
- **Framer Motion** — subtle page and scroll-reveal animations (no styling)

No Bootstrap, Material UI, or other CSS component frameworks are used.

## Features

**Layout & navigation**
- Sticky, translucent navbar with active-link states
- Hamburger mobile menu below the `md` breakpoint (closes on route change or Escape)
- Consistent four-column footer that stacks on smaller screens
- Back-to-top button

**Home page** — hero with CTAs and image collage, About preview, Programs & Activities (3 cards), Latest Notices (3 cards, each linking to the full notice), Upcoming Events, call-to-action banner

**About page** — introduction, mission & vision, What We Do, Impact & Achievements (clearly labelled placeholders, no invented statistics), Get Involved

**Notices page** — 7 notice cards with title, description, date, colour-coded category, Read More dialog; search + category filter; empty state with "Clear filters"

**Programs & Program Details** — 6 program cards with image, title, description, category, duration and View Details; search + category filter; empty state; dynamic details page with breadcrumb, back navigation, quick-facts sidebar and related programs; not-found message for invalid IDs

**Contact page** — Full Name, Email, Subject, Message; styled focus/hover/error states; per-field validation messages; error summary; success confirmation (frontend only — no data is sent)

## Tailwind CSS Usage

| Concept | Where it is applied |
| --- | --- |
| Custom theme | `src/index.css` — `@theme` defines the `brand-*` green palette, `ink`/`muted`/`line` text & border colours, font stack, and `shadow-card` shadows |
| Responsive design | `sm:` / `md:` / `lg:` / `xl:` prefixes for grids (1 → 2 → 3 columns), navbar switch, hero and header layouts, typography sizes |
| Flexbox | Navbar, footer bottom bar, buttons, card internals, filter bar |
| CSS Grid | Card grids, hero collage, footer columns, About and Contact layouts |
| States | `hover:`, `focus:`, `focus-visible:`, `active:`, `group-hover:`, `aria-invalid` styling on form fields |
| Reusable components | `Button`, `Badge`, `Container`, `Section`, `SectionHeading`, `PageHeader`, `FilterBar`, `EmptyState`, `ProgramCard`, `NoticeCard`, `EventCard` |

The only custom CSS is a small `@layer base` block in `index.css` (smooth scrolling, body defaults, pointer cursor for buttons).

## Project Structure

```
ysse-main-portal/
├── public/
├── screenshots/week-8/      # Desktop, tablet and mobile screenshots
├── scripts/
│   └── capture-screenshots.mjs
├── src/
│   ├── assets/images/       # Logo, hero, header and program images
│   ├── components/          # Navbar, Footer, Button, Badge, Container, Section,
│   │                        # SectionHeading, PageHeader, FilterBar, EmptyState,
│   │                        # ProgramCard, NoticeCard, EventCard, Reveal, BackToTop
│   ├── data/                # programs.js, notices.js, events.js, navigation.js
│   ├── layouts/             # MainLayout (Navbar + Outlet + Footer)
│   ├── pages/               # Home, About, Notices, Programs, ProgramDetails, Contact, NotFound
│   ├── utils/               # formatDate.js
│   ├── App.jsx              # Route definitions
│   ├── main.jsx             # App entry point
│   └── index.css            # Tailwind import + theme tokens
├── index.html
├── package.json
└── vite.config.js           # React + Tailwind CSS Vite plugins
```

## Installation & Running Locally

Prerequisites: [Node.js](https://nodejs.org/) 20 or newer.

1. Clone the repository and open the project folder:
   ```bash
   git clone <repository-url>
   cd ysse-main-portal
   ```
2. Install dependencies:
   ```bash
   npm install
   ```
3. Start the development server:
   ```bash
   npm run dev
   ```
4. Open `http://localhost:5173` in your browser.

Other scripts:

```bash
npm run build     # production build into dist/
npm run preview   # preview the production build
npm run lint      # lint with oxlint
```

### Regenerating screenshots

With the dev server running, `node scripts/capture-screenshots.mjs` captures full-page desktop (1440px), tablet (768px) and mobile (390px) screenshots into `screenshots/week-8/` using an installed Chrome or Edge (no extra packages needed).

## Notes

- Frontend-only project: the contact form validates input but does not send data anywhere.
- Notices, programs, events, contact details, and impact figures are sample/placeholder content, not official YSSE data.
