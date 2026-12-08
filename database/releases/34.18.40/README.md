# OrniAlleva Clienti 34.18.40

Promotion from development commit `6d5508357ee9523978a15f0c35007b30c4c8f2f6` to Clienti, based on `e597693e9984da2d2801685d1bca8a96a4a50a8e`.

The production Supabase project and publishable configuration remain unchanged. The production PWA cache name is retained, preserving the existing manual update flow. Runtime files and assets are copied from the tested development release; release notes and channel identify Clienti. No CSS override is added.

Shared reference catalogs were staged privately and promoted in one atomic migration. Baseline fingerprints reject concurrent catalog edits; fingerprints of 27 customer tables were checked before and after the import. Existing production-only reference tables and rows remain intact. Three development null defaults were normalized to the stronger production schema (source metadata, empty mutation aliases, new locus timestamp). Template status constraints now also accept the explicit UNVERIFIED value, preserving its unverified meaning. The private staging schema was removed after success.

The migration replaced the two changed catalog views, applied development security_invoker settings, and installed the atomic reset RPC and pure recessive-cross helper. Development-only AI/test infrastructure and administrative test helpers were not copied.

Verified on the actual Clienti database: 685 active associations, 519 enabled, 166 pending. All 519 production permissions resolve to the frontend calculator. Read access through the application role was checked for the updated views. No real farm reset was executed.

Validation passed: 37 inline scripts, reset cancellation/error/rollback/guest/photo pagination scenarios, guest catalog checks, 254 positive and 212 negative complex-genetics cases, and synthetic database reset scenarios rolled back completely. Season reset retains all subjects including registered chicks, photos and genealogy; full reset remains scoped to the selected farm.

Files 00 through 99 record the guarded promotion in execution order; they are deployment evidence, not automatically run by the browser. The historical audits in ../../audits originate from the development validation work.
