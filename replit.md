# Vyntra — Digital Marketplace

A cyberpunk-themed digital marketplace for gaming and digital services (Discord, Roblox, Steam, Social Media, AI tools). Dark neon aesthetic, glassmorphism UI, instant digital delivery, similar quality to Sellix/Whop.

## Run & Operate

- `pnpm --filter @workspace/api-server run dev` — run the API server (port 8080, proxied at `/api`)
- `pnpm --filter @workspace/vyntra run dev` — run the frontend (proxied at `/`)
- `pnpm run typecheck` — full typecheck across all packages
- `pnpm run build` — typecheck + build all packages
- `pnpm --filter @workspace/api-spec run codegen` — regenerate API hooks and Zod schemas from the OpenAPI spec
- `pnpm --filter @workspace/db run push` — push DB schema changes (dev only)
- Required env: `DATABASE_URL` — Postgres connection string, `SESSION_SECRET` — JWT signing key

## Stack

- pnpm workspaces, Node.js 24, TypeScript 5.9
- Frontend: React 18 + Vite, Wouter (routing), TanStack Query, Tailwind CSS v4, shadcn/ui
- API: Express 5 + pino logging
- DB: PostgreSQL + Drizzle ORM
- Auth: JWT (bearer token in localStorage under key `vyntra_token`)
- Charts: Recharts (admin dashboard)
- Validation: Zod (`zod/v4`), `drizzle-zod`
- API codegen: Orval (from OpenAPI spec)
- Build: esbuild (CJS bundle)

## Where things live

- `lib/db/src/schema/` — all DB tables (users, categories, products, orders, cart, wishlist, reviews, coupons, tickets, logs)
- `lib/api-spec/openapi.yaml` — OpenAPI contract (source of truth for API shape)
- `lib/api-client-react/src/generated/` — generated React Query hooks and Zod schemas
- `artifacts/api-server/src/routes/` — all route handlers (auth, categories, products, reviews, cart, wishlist, orders, coupons, tickets, admin, marketplace)
- `artifacts/api-server/src/middlewares/auth.ts` — JWT auth middleware (requireAuth, requireAdmin, optionalAuth)
- `artifacts/vyntra/src/pages/` — all frontend pages
- `artifacts/vyntra/src/hooks/use-auth.tsx` — auth context (AuthProvider, useAuth)
- `artifacts/vyntra/src/index.css` — cyberpunk CSS variables and utility classes

## Architecture decisions

- JWT stored in localStorage (not cookies) — allows bearer token auth for API calls via `setAuthTokenGetter` in custom-fetch
- All API routes prefixed with `/api`, served by the Express server; frontend served at `/`
- Single dark-only theme (`:root, .dark` share same palette): bg `240 20% 5%`, primary purple `262 83% 58%`, accent blue `217 91% 60%`
- Products have `deliveryType: instant | manual`; instant delivery generates a random key on order creation
- Admin account: `admin@vyntra.gg` / `admin123`
- Coupon `VYNTRA10` gives 10% off

## Product

Vyntra is a full-stack digital marketplace featuring:
- Marketplace with search, filtering by category/price/stock, sort options
- Product detail pages with reviews, related products, add to cart/wishlist
- Shopping cart with quantity management and coupon validation
- Checkout with multiple payment method selection
- User dashboard: order history, delivery keys, wishlist, referral codes
- Support ticket system (user + staff reply)
- Admin panel: stats/charts, product CRUD, user management (ban/role), order browser, coupon creator, activity logs

## User preferences

- Cyberpunk dark theme (neon purple/blue), glassmorphism cards — maintain at all times
- Similar quality to Sellix/Sellpass/Whop
- No emojis in UI unless using icons

## Gotchas

- Run `pnpm --filter @workspace/api-spec run codegen` after changing `openapi.yaml`
- DB tables pushed to postgres; run `pnpm --filter @workspace/db run push` after schema changes
- `req.params.id` is `string | string[]` in Express 5 — always parse with `Array.isArray` check
- Use `res.status(...).json(...); return;` never `return res.status(...).json(...)` in Express 5 async handlers
- The `setAuthTokenGetter` import comes from `@workspace/api-client-react` (the main index) — never use the direct `src/custom-fetch` path
- `toast` hook is at `@/hooks/use-toast` (not `@/components/ui/use-toast`)

## Pointers

- See the `pnpm-workspace` skill for workspace structure, TypeScript setup, and package details
