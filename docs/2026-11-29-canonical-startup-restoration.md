# Clienti startup regression investigation

User still reports green/white screen on iPhone after cache recovery. Comparing the pre-change 34.18.9 HTML against current Clienti showed that removal of two malformed base64 fragments had unintentionally enabled the entire legacy v251-ui-js script. That script overrides v1811InitLingua and installs extra language/home UI. Previously a syntax error prevented all of it from executing.

Removed the accidentally activated legacy script, retaining the original canonical v1811InitLingua. This restores the previous effective initialization rather than reintroducing malformed syntax. The standards changes and hidden AI functions remain. No CSS changes, no Supabase data changes, no Sviluppo changes.

Verified: original legacy block fails parsing; current 37 inline scripts compile; only canonical initializer remains; AI couples button absent. Updated application cache generation to v4-canonical-startup so stale HTML is replaced. The worker rejects HTML with the legacy override still present.

This is a confirmed code regression but not yet a confirmed explanation of the user's iPhone failure. Desktop login success alone does not establish iOS standalone recovery. Device confirmation remains required.
