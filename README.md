# CookieBox.sk CMP: Google Tag Manager template

Official Google Tag Manager tag template for [CookieBox.sk](https://cookiebox.sk), a consent
management platform (cookie banner) with Google Consent Mode v2. Not affiliated with CookieBox.ro.

## What the tag does

1. Sets Google Consent Mode v2 **defaults** before any other tag fires. Without configuration,
   necessary (`security_storage`) and functional (`functionality_storage`) storage are granted and
   everything else is `denied` (optionally only in the EU/EEA, the United Kingdom and Switzerland).
   The **Default consent settings** table sets your own default per region: one row per region list
   (`SK, CZ`, `EEA` for EU/EEA + UK + CH, empty or `All` for everywhere).
2. Restores a returning visitor's stored choice synchronously from the `cmp_consent` cookie, so
   Google tags respect it without waiting for the network.
3. Loads the CookieBox banner for your site from `https://cdn.cookiebox.sk/`.
4. When the visitor decides, the banner calls the listener this template registers, and the
   template updates consent with the Tag Manager consent API (`updateConsentState`), as Google
   recommends for CMP templates. The banner also pushes the `cmp_consent_update` event to the data
   layer for other tags.

## Setup

1. In GTM open **Templates > Search Gallery** and add **CookieBox.sk CMP**.
2. Create a new tag from the template and enter your **Site ID** (`cmp_...`) from the CookieBox
   dashboard (Installation tab).
3. Trigger: **Consent Initialization - All Pages**.
4. Google tags (GA4, Google Ads) respect Consent Mode automatically. For other tags use the
   `cmp_consent_update` event or the triggers described in the CookieBox installation guide.

## Permissions

| Permission | Why |
|---|---|
| Access consent state | Set defaults and update consent for the Consent Mode types |
| Read cookie `cmp_consent` | Restore the visitor's stored choice |
| Inject script from `https://cdn.cookiebox.sk/` | Load the banner |
| Write data layer keys `ads_data_redaction`, `url_passthrough`, `developer_id.*` | Optional Google settings and the CMP developer ID |
| Read / write global `__cmp_default` | Tells the banner that defaults were already set |
| Read / execute global `__cmp_addConsentListener` | Registers the consent listener with the banner |
| Logging (debug only) | Report an invalid Site ID or a loader error in preview mode |

## Support

Questions and bug reports: [GitHub Issues](../../issues) or https://cookiebox.sk.

## License

Copyright 2026 Concinnity s.r.o. The template code in this repository is licensed under the
Apache License 2.0, see [LICENSE](LICENSE). The CookieBox banner it loads from cdn.cookiebox.sk is not part of this license.
