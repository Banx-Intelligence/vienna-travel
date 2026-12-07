# Activity catalog v1

Seed dataset derived from the existing Vienna itinerary. Stable activity IDs differ from stop IDs. `legacyVisitKey` maps old checkmarks to future stop IDs. Unknown fields are null; inherited content is not verified. The current UI still uses the original itinerary; v5 will migrate rendering and editing to this catalog. Never repurpose an existing ID. Price records identify scope, currency and verification status. Images require original license verification before public redistribution.


V5: editorial starter pool; unverified entries intentionally omit price, hours, coordinates and photos. The catalog is embedded in the offline HTML build; keep it synchronized with activities.json. Custom plan stored under vie5-plan; stable stop IDs preserve completed state when retimed.

V5.1: local recommendation ranking uses category affinity, planned activity exclusion and explicit filters. Budget and distance filters require actual structured values; unknowns never qualify. Indoor category is a heuristic, not live weather or opening-hours validation.

V5.2: separate schedule module; approximate inherited coordinates and structured duration estimates. Day map reflects itinerary; unknown coordinates remain null. Walk estimate is a heuristic, not routing. No automatic reordering.

V5.3: smart explorer and immediate swaps. Suggested gaps are heuristic, use 60-minute defaults and 20-minute buffers, not verified routes or opening hours.

V5.4: independent must-see IDs, protected replacement and deletion, explicit move/swap proposals. Timing uses estimated durations and buffers; no verified opening hours or booking constraints.

V5.5: local heuristic trip engine, explicit fixed stop IDs, protected past/visited/logistics, must-see priority, geographical scoring and a persistent backlog. Estimates are not opening-hours, booking, budget or route validation. Preview before apply; old backups migrate.

V5.6: visual-only redesign, separated legacy base.css and token-based design.css. Uses existing attributed Wikimedia images and system fonts; no new paid service. Existing itinerary and engine modules unchanged.

V5.7: Vienna Signature — SVG monogram and winter ornament, immediate readiness-driven splash, local brand stylesheet and safe action feedback. Existing scheduling modules unchanged.

V5.8: dated opening windows for Dec 20–23 2026, official source URLs, selected price fields, approximate coordinate quality, curated tags and attributed Wikimedia photos. Unknown hours remain unknown. No live ticket or route verification. Fixed stops remain unchanged.