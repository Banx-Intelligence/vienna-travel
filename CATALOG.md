# Activity catalog v1

Seed dataset derived from the existing Vienna itinerary. Stable activity IDs differ from stop IDs. `legacyVisitKey` maps old checkmarks to future stop IDs. Unknown fields are null; inherited content is not verified. The current UI still uses the original itinerary; v5 will migrate rendering and editing to this catalog. Never repurpose an existing ID. Price records identify scope, currency and verification status. Images require original license verification before public redistribution.


V5: editorial starter pool; unverified entries intentionally omit price, hours, coordinates and photos. The catalog is embedded in the offline HTML build; keep it synchronized with activities.json. Custom plan stored under vie5-plan; stable stop IDs preserve completed state when retimed.