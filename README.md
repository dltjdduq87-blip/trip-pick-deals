# Trip Pick Deals

A small static page that sorts Trip.com hotel, flight and attraction searches by city and
travel style. Every booking link is an official Trip.com affiliate link created in the
Trip.com Partners dashboard (Alliance ID `10755347`, Site ID `332350327`).

- No prices, discounts or availability are shown on these pages. All of that is live on Trip.com.
- English by default, with an EN / KO toggle.

## Files

- `index.html` — the whole page (HTML + CSS + JS in one file, no build step)
- `.nojekyll` — lets GitHub Pages serve the files as-is

## Official assets used

| What | Source |
| --- | --- |
| Search Box widget | Partners > Affiliate Tools > Search Box, `S22169744` (iframe) |
| Hotel links | Affiliate Link > Hotels page, one per city (Seoul 274, Busan 253, Jeju 737, Osaka 219, Tokyo 228, Manila 364, Cebu 35831) |
| Flights | Affiliate Link > Flights page, Seoul → Manila (SEL → MNL) |
| Attractions | Affiliate Link > Attractions & Tours, Osaka |
| eSIM | Affiliate Link > Custom link, Trip.com eSIM store |
| Airport transfer | Affiliate Link > Custom link, NAIA (MNL) transfers |

Generated 2026-12-14. Re-create the links in the dashboard if a `trip_sub3` ad ID is retired.

## Affiliate disclosure

This is an independent affiliate site, not run by Trip.com. Booking through a link here may
earn a commission at no extra cost to the visitor.
