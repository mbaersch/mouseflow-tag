# Mouseflow [unofficial] – GTM Tag Template

An **unofficial** Google Tag Manager tag template for [Mouseflow](https://mouseflow.com/). It covers the
[Mouseflow JavaScript API](https://js-api-docs.mouseflow.com/) so that no Custom HTML tags are needed:

- **Initialization** – loads the tracking script (replaces the built-in Mouseflow tag) with optional
  consent check and all documented settings
- **Actions** – virtual pageviews, custom variables, tags, identify, custom friction, 404 friction,
  form events, recording control and revenue events, several of them in one tag

Tags, variables and stars after the visit, e.g. from a CRM workflow through a server container, can be sent
with the server-side companion template
[Mouseflow API (unofficial) – Server-side](https://github.com/mbaersch/mouseflow-api-server).

This template is not affiliated with or supported by Mouseflow.

[![Template Status](https://img.shields.io/badge/Community%20Template%20Gallery%20Status-published-green)](https://tagmanager.google.com/gallery/#/owners/mbaersch/templates/mouseflow-tag) ![Repo Size](https://img.shields.io/github/repo-size/mbaersch/mouseflow-tag) ![License](https://img.shields.io/github/license/mbaersch/mouseflow-tag)

---

## Setup

1. Import `template.tpl` in GTM under *Templates → Tag Templates → New → ⋮ → Import*.
2. Create an **init tag**: check *Initialize Mouseflow*, enter the website ID and fire it on
   *Initialization – All Pages* (or *All Pages*). Remove the built-in Mouseflow tag – loading the script
   twice causes duplicate recordings.
3. Create **action tags** as needed, e.g. a virtual pageview on a history change or a revenue event on the
   `purchase` event.

Init and actions can be combined in one tag. Firing an init tag again is safe: settings are applied and
the script is loaded only once per page.

## Initialization

| Field | Mouseflow API |
|---|---|
| Website ID | `https://cdn.mouseflow.com/projects/<website ID>.js` |
| Disable auto-start | `_mfq.push(["config", "autoStart", false])` |
| Virtual path of the first pageview | `_mfq.push(["config", "path", path])` |
| HTML snapshot delay | `_mfq.push(["config", "htmlDelay", ms])` |
| Disable auto-tagging | `_mfq.push(["config", "autoTagging", false])` |
| Do Not Track | `_mfq.push(["config", "honorDoNotTrack", true])` |
| Disable dead-click detection | `_mfq.push(["config", "enableDeadClick", false])` |
| 404 page title identifiers | `_mfq.push(["config", "notFoundIdentifiers", [...]])` |
| Cross-domain recording | `window.mouseflowCrossDomainSupport = true` |
| Override href | `window.mouseflowHref = "..."` |
| Advanced form configuration | `_mfq.push(["config", "forms", [...]])` – variable returning an array, or JSON text |
| Form submit timeout | `window.mouseflowRegisterSubmitTimeout = ms` |

### Consent

Mouseflow has no consent mode of its own. The template therefore controls **whether the tracking script
is loaded at all**:

| Consent check | Behavior |
|---|---|
| None | Script is loaded. Use triggers or GTM's built-in consent checks to control the tag. |
| Google Consent Mode | Reads the selected consent type (default `analytics_storage`). If consent is granted later on the same page, a consent listener loads the script. |
| Manual | A value such as a variable: `true`, `1`, `"true"`, `"granted"` or `"yes"` count as granted. Fire the tag again after a consent decision to apply it. |

Without consent, commands are only collected in `window._mfq` and nothing is sent to Mouseflow. If the
script is loaded and consent is revoked, the recording is ended with `mouseflow.stopSession()` (can be
switched off). If consent is granted again on the same page, recording restarts with `mouseflow.start()`
unless auto-start is disabled.

## Actions

Actions run in this order, independent of their order in the tag:

| # | Action | Mouseflow API |
|---|---|---|
| 1 | Virtual pageview | `_mfq.push(["newPageView", path])` |
| 2 | Custom variables (table) | `_mfq.push(["setVariable", key, value])`, with *Keep first value*: `..., "session", false` |
| 3 | Tags (table) | `_mfq.push(["tag", tag])` |
| 4 | Identify visitor | `_mfq.push(["identify", userInfo])` – only on select Mouseflow plans |
| 5 | Custom friction | `_mfq.push(["addFriction", score, name])` – score is sent as integer |
| 6 | Form event | `_mfq.push(["formSubmitAttempt" / "formSubmitSuccess" / "formSubmitFailure", formId])` |
| 7 | Start recording | `mouseflow.start()` |
| 8 | 404 friction | `mouseflow.pageNotFound()` |
| 9 | Revenue event | `mouseflow.addCustomEvent({...})` |
| 10 | Pause / end recording | `mouseflow.stop()` / `mouseflow.stopSession()` |

The virtual pageview runs first, so tags and friction of the same tag belong to the new pageview.

### Timing: queue vs. direct calls

Commands pushed to `_mfq` are queued and processed when the script has loaded, so they can be sent at
any time. Calls on the `mouseflow` object (rows 7–10) only work after loading. The template buffers them
and sends them as soon as an init tag of this template has loaded the script – no tag sequencing is
needed. If the script was loaded in another way (e.g. the built-in tag or hard-coded), the template
detects this via `mouseflow.isRecording()` and calls the functions directly; calls buffered before that
are sent with the next execution of this template.

### Revenue events

`checkout-started` and `order-placed` according to the
[Mouseflow docs](https://js-api-docs.mouseflow.com/#revenue-events). The event type *From event name*
(default) lets one tag handle both GA4 events: it reads the current dataLayer `event` and sends
`checkout-started` for `begin_checkout` and `order-placed` for `purchase`. Any other event name fails the
tag, so fire it only on these two events.

With the data source *GA4 ecommerce object*, the template reads `ecommerce` from the dataLayer:

| Mouseflow | GA4 |
|---|---|
| `currency` | `currency` |
| `revenue` | `value` |
| `total` | `value + tax + shipping` |
| `discount` | sum of the product discounts |
| `coupon`, `affiliation` | `coupon`, `affiliation` |
| `order_id` | `transaction_id` (order-placed only) |
| `products[]` | `items[]`: `item_id` → `product_id`, `item_name` → `name`, `price`, `quantity`, `item_category` → `category`, `item_brand` → `brand`, `discount × quantity` → `discount`; optionally `item_id` → `sku` |

Each field in the tag overrides the GA4 value.

**Checkout ID** is required by Mouseflow for both event types and is a mandatory field of the tag. It links
`checkout-started` and `order-placed` and must have the same value in both events. GA4 has no
such ID, and the template deliberately does not create or store one. Use a value your shop already
provides (e.g. a cart or checkout ID in the dataLayer). If you persist an ID in the browser yourself
(cookie, sessionStorage), take this into account in your consent management.

Validation: required fields (`checkout_id`, `order_id` for order-placed, `currency` as a 3-letter ISO code,
`total`, `revenue`) must be present, otherwise the event is not sent and the tag fails. Amounts are
rounded to 2 decimals, products without `product_id`, `name` or a valid `price` are skipped, and the list
is limited to 100 products.

## Debugging

All actions are written to the browser console in GTM preview mode, prefixed with `[Mouseflow tag]`.
Invalid input (e.g. a non-integer friction score or an incomplete revenue event) makes the tag report
*Failed* in Tag Assistant.

## Related templates

Session or playback data for other tools (e.g. the Mouseflow playback URL as a GA4 parameter) is not part
of this tag. In case you need this, I suggest using the variable template
[Mouseflow Session Playback URL](https://github.com/Jude-Nwachukwu/mouseflow-session-playback-url-gtm) by
Jude Nwachukwu ([gallery](https://tagmanager.google.com/gallery/#/owners/Jude-Nwachukwu/templates/mouseflow-session-playback-url-gtm)).

## Permissions

| Permission | Scope |
|---|---|
| Injects scripts | `https://cdn.mouseflow.com/projects/*` |
| Accesses global variables | `_mfq` (read/write/execute), `mouseflowCrossDomainSupport`, `mouseflowHref`, `mouseflowRegisterSubmitTimeout` (write), `mouseflow.isRecording`, `.start`, `.stop`, `.stopSession`, `.pageNotFound`, `.addCustomEvent` (execute) |
| Accesses consent state | read only, standard consent types |
| Reads data layer | `ecommerce`, `event` |
| Accesses template storage | loading state, consent state and buffered calls per page |
| Logs to console | debug mode only |

## Development

The tests in the `___TESTS___` section of `template.tpl` run in the GTM template editor (*Tests → Run
tests*). For quick local checks of the template logic there is a Node runner with a minimal emulation of
the sandbox APIs:

```bash
node res/run-tests.js            # VERBOSE=1 also prints the logToConsole output
```

It does not replace the test run in GTM: the real sandbox, permissions and API behavior are only checked
there.

## License

[Apache License 2.0](LICENSE)
