___TERMS_OF_SERVICE___

By creating or modifying this file you agree to Google Tag Manager's Community
Template Gallery Developer Terms of Service available at
https://developers.google.com/tag-manager/gallery-tos (or such other URL as
Google may provide), as modified from time to time.


___INFO___

{
  "type": "TAG",
  "id": "cvt_temp_public_id",
  "version": 1,
  "securityGroups": [],
  "displayName": "Mouseflow [unofficial]",
  "categories": [
    "HEAT_MAP",
    "SESSION_RECORDING",
    "ANALYTICS"
  ],
  "brand": {
    "id": "brand_dummy",
    "displayName": "Mouseflow [unofficial]"
  },
  "description": "Unofficial Mouseflow tag: loads the tracking script with optional consent check and settings, and sends virtual pageviews, tags, variables, identify, friction, form events, recording control and revenue events via the Mouseflow JS API.",
  "containerContexts": [
    "WEB"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "CHECKBOX",
    "name": "initEnabled",
    "checkboxText": "Initialize Mouseflow (load the tracking script)",
    "simpleValueType": true,
    "defaultValue": false,
    "help": "Replaces the built-in Mouseflow tag. Fire it once per page, e.g. on 'Initialization - All Pages'. Firing it again is safe: the script is only loaded once."
  },
  {
    "type": "GROUP",
    "name": "initGroup",
    "displayName": "Initialization",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "TEXT",
        "name": "websiteId",
        "displayName": "Website ID",
        "simpleValueType": true,
        "valueHint": "e.g. 0a1b2c3d-4e5f-6789-abcd-ef0123456789",
        "help": "Found in the Mouseflow tracking code: cdn.mouseflow.com/projects/<b>WEBSITE-ID</b>.js",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          },
          {
            "type": "REGEX",
            "args": [
              "^\\s*[A-Za-z0-9-]+\\s*$"
            ],
            "errorMessage": "Only letters, digits and hyphens."
          }
        ],
        "alwaysInSummary": true
      },
      {
        "type": "GROUP",
        "name": "consentGroup",
        "displayName": "Consent",
        "groupStyle": "ZIPPY_OPEN",
        "subParams": [
          {
            "type": "RADIO",
            "name": "consentMode",
            "displayName": "Consent check",
            "radioItems": [
              {
                "value": "none",
                "displayValue": "None (consent is handled by triggers or GTM's built-in consent checks)"
              },
              {
                "value": "gcm",
                "displayValue": "Read from Google Consent Mode"
              },
              {
                "value": "manual",
                "displayValue": "Set manually (e.g. from a variable)"
              }
            ],
            "simpleValueType": true,
            "defaultValue": "none",
            "help": "Mouseflow has no consent mode of its own. Without consent the tracking script is not loaded at all; commands are kept in the _mfq queue and are only sent once consent is granted on the same page."
          },
          {
            "type": "SELECT",
            "name": "gcmConsentType",
            "displayName": "Consent type",
            "macrosInSelect": false,
            "selectItems": [
              {
                "value": "analytics_storage",
                "displayValue": "analytics_storage"
              },
              {
                "value": "ad_storage",
                "displayValue": "ad_storage"
              },
              {
                "value": "functionality_storage",
                "displayValue": "functionality_storage"
              },
              {
                "value": "personalization_storage",
                "displayValue": "personalization_storage"
              },
              {
                "value": "security_storage",
                "displayValue": "security_storage"
              },
              {
                "value": "ad_user_data",
                "displayValue": "ad_user_data"
              },
              {
                "value": "ad_personalization",
                "displayValue": "ad_personalization"
              }
            ],
            "simpleValueType": true,
            "defaultValue": "analytics_storage",
            "help": "If consent is granted later on the same page, the script is loaded via a consent listener.",
            "enablingConditions": [
              {
                "paramName": "consentMode",
                "paramValue": "gcm",
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "TEXT",
            "name": "manualConsent",
            "displayName": "Consent granted",
            "simpleValueType": true,
            "valueHint": "{{Mouseflow Consent}}",
            "help": "Treated as granted for true, 1, \"true\", \"granted\" or \"yes\". To react to a later consent decision, fire this tag again (e.g. on the CMP's consent event).",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ],
            "enablingConditions": [
              {
                "paramName": "consentMode",
                "paramValue": "manual",
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "CHECKBOX",
            "name": "stopOnRevoke",
            "checkboxText": "End the recording when consent is revoked (mouseflow.stopSession)",
            "simpleValueType": true,
            "defaultValue": true,
            "help": "If consent is granted again on the same page, recording is restarted with mouseflow.start() unless auto-start is disabled.",
            "enablingConditions": [
              {
                "paramName": "consentMode",
                "paramValue": "none",
                "type": "NOT_EQUALS"
              }
            ]
          }
        ]
      },
      {
        "type": "GROUP",
        "name": "recordingGroup",
        "displayName": "Recording settings",
        "groupStyle": "ZIPPY_OPEN",
        "subParams": [
          {
            "type": "CHECKBOX",
            "name": "autoStartDisabled",
            "checkboxText": "Disable auto-start",
            "simpleValueType": true,
            "defaultValue": false,
            "help": "config autoStart = false. Recording then needs an action 'Start recording'."
          },
          {
            "type": "TEXT",
            "name": "virtualPath",
            "displayName": "Virtual path of the first pageview",
            "simpleValueType": true,
            "valueHint": "/virtual/path",
            "help": "config path. Overrides location.pathname for the first pageview. Use the action 'Virtual pageview' for later pageviews."
          },
          {
            "type": "TEXT",
            "name": "htmlDelay",
            "displayName": "HTML snapshot delay (ms)",
            "simpleValueType": true,
            "valueHint": "1000",
            "help": "config htmlDelay. Delay of the heatmap HTML snapshot, Mouseflow default 1000.",
            "valueValidators": [
              {
                "type": "NON_NEGATIVE_NUMBER"
              }
            ]
          },
          {
            "type": "CHECKBOX",
            "name": "autoTaggingDisabled",
            "checkboxText": "Disable auto-tagging",
            "simpleValueType": true,
            "defaultValue": false,
            "help": "config autoTagging = false"
          },
          {
            "type": "CHECKBOX",
            "name": "honorDoNotTrack",
            "checkboxText": "Do not record visitors with 'Do Not Track' enabled",
            "simpleValueType": true,
            "defaultValue": false,
            "help": "config honorDoNotTrack = true"
          },
          {
            "type": "CHECKBOX",
            "name": "deadClickDisabled",
            "checkboxText": "Disable dead-click detection",
            "simpleValueType": true,
            "defaultValue": false,
            "help": "config enableDeadClick = false"
          },
          {
            "type": "SIMPLE_TABLE",
            "name": "notFoundIdentifiers",
            "displayName": "404 page title identifiers",
            "help": "config notFoundIdentifiers. Replaces the default check of document.title for \"Not Found\" / \"404\".",
            "simpleTableColumns": [
              {
                "defaultValue": "",
                "displayName": "Text in document.title",
                "name": "identifier",
                "type": "TEXT"
              }
            ],
            "newRowButtonText": "Add identifier"
          },
          {
            "type": "CHECKBOX",
            "name": "crossDomainSupport",
            "checkboxText": "Enable cross-domain recording",
            "simpleValueType": true,
            "defaultValue": false,
            "help": "window.mouseflowCrossDomainSupport = true. All domains must be added in the Mouseflow settings and use the same tracking code."
          },
          {
            "type": "TEXT",
            "name": "href",
            "displayName": "Override href",
            "simpleValueType": true,
            "valueHint": "https://example.com",
            "help": "window.mouseflowHref. Mouseflow captures this href instead of the real one."
          }
        ]
      },
      {
        "type": "GROUP",
        "name": "formsGroup",
        "displayName": "Form settings",
        "groupStyle": "ZIPPY_OPEN",
        "subParams": [
          {
            "type": "TEXT",
            "name": "formsConfig",
            "displayName": "Advanced form configuration",
            "simpleValueType": true,
            "valueHint": "{{Mouseflow Forms Config}}",
            "help": "config forms. A variable returning an array of objects with formPath, redirectPath, target {selector, text} and result (\"success\" / \"failure\"), or the same array as JSON text. See https://js-api-docs.mouseflow.com/#advanced-form-configuration"
          },
          {
            "type": "TEXT",
            "name": "registerSubmitTimeout",
            "displayName": "Form submit timeout (ms)",
            "simpleValueType": true,
            "valueHint": "2000",
            "help": "window.mouseflowRegisterSubmitTimeout, Mouseflow default 2000.",
            "valueValidators": [
              {
                "type": "NON_NEGATIVE_NUMBER"
              }
            ]
          }
        ]
      }
    ],
    "enablingConditions": [
      {
        "paramName": "initEnabled",
        "paramValue": true,
        "type": "EQUALS"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "actionsGroup",
    "displayName": "Actions",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "CHECKBOX",
        "name": "pageviewEnabled",
        "checkboxText": "Virtual pageview",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "newPageView: ends the current pageview and starts a new one. Runs before all other actions of this tag, so tags and friction belong to the new pageview."
      },
      {
        "type": "TEXT",
        "name": "pageviewPath",
        "displayName": "Virtual path",
        "simpleValueType": true,
        "valueHint": "{{Page Path}}",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "enablingConditions": [
          {
            "paramName": "pageviewEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "variablesEnabled",
        "checkboxText": "Custom variables",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "setVariable: key/value pairs on session level."
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "variables",
        "displayName": "",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Key",
            "name": "key",
            "type": "TEXT",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "defaultValue": "",
            "displayName": "Value",
            "name": "value",
            "type": "TEXT"
          },
          {
            "defaultValue": "no",
            "displayName": "Keep first value",
            "name": "keep",
            "type": "SELECT",
            "selectItems": [
              {
                "value": "no",
                "displayValue": "No (overwrite)"
              },
              {
                "value": "yes",
                "displayValue": "Yes (never overwrite)"
              }
            ]
          }
        ],
        "newRowButtonText": "Add variable",
        "enablingConditions": [
          {
            "paramName": "variablesEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ],
        "help": "'Keep first value' sends \"session\", false: the variable is not overwritten later in the same session."
      },
      {
        "type": "CHECKBOX",
        "name": "tagsEnabled",
        "checkboxText": "Tags",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "tag: labels on pageview level."
      },
      {
        "type": "SIMPLE_TABLE",
        "name": "tags",
        "displayName": "",
        "simpleTableColumns": [
          {
            "defaultValue": "",
            "displayName": "Tag",
            "name": "tag",
            "type": "TEXT",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          }
        ],
        "newRowButtonText": "Add tag",
        "enablingConditions": [
          {
            "paramName": "tagsEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "identifyEnabled",
        "checkboxText": "Identify visitor",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "identify: only available on select Mouseflow plans."
      },
      {
        "type": "TEXT",
        "name": "identifyValue",
        "displayName": "User info",
        "simpleValueType": true,
        "valueHint": "{{User ID}}",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "enablingConditions": [
          {
            "paramName": "identifyEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "frictionEnabled",
        "checkboxText": "Custom friction",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "addFriction: impact score and event name."
      },
      {
        "type": "TEXT",
        "name": "frictionScore",
        "displayName": "Friction score",
        "simpleValueType": true,
        "valueHint": "e.g. 2",
        "help": "Integer impact score.",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          },
          {
            "type": "REGEX",
            "args": [
              "^-?\\d+$"
            ],
            "errorMessage": "Please enter an integer."
          }
        ],
        "enablingConditions": [
          {
            "paramName": "frictionEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "frictionName",
        "displayName": "Event name",
        "simpleValueType": true,
        "valueHint": "e.g. lead form error",
        "enablingConditions": [
          {
            "paramName": "frictionEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "notFoundEnabled",
        "checkboxText": "404 friction",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "Calls mouseflow.pageNotFound()."
      },
      {
        "type": "CHECKBOX",
        "name": "formEventEnabled",
        "checkboxText": "Form event",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "Custom form submit events."
      },
      {
        "type": "SELECT",
        "name": "formEventType",
        "displayName": "Event",
        "macrosInSelect": false,
        "selectItems": [
          {
            "value": "formSubmitAttempt",
            "displayValue": "Submit attempt"
          },
          {
            "value": "formSubmitSuccess",
            "displayValue": "Submit success"
          },
          {
            "value": "formSubmitFailure",
            "displayValue": "Submit failure"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "formSubmitAttempt",
        "enablingConditions": [
          {
            "paramName": "formEventEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "TEXT",
        "name": "formId",
        "displayName": "Form ID",
        "simpleValueType": true,
        "valueHint": "e.g. 1a2b3c4d or #contact-form",
        "help": "Form ID from the Mouseflow form report URL, or the CSS selector Mouseflow uses for the form.",
        "valueValidators": [
          {
            "type": "NON_EMPTY"
          }
        ],
        "enablingConditions": [
          {
            "paramName": "formEventEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "recordingControlEnabled",
        "checkboxText": "Recording control",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "Calls on the mouseflow object."
      },
      {
        "type": "SELECT",
        "name": "recordingCommand",
        "displayName": "Command",
        "macrosInSelect": false,
        "selectItems": [
          {
            "value": "start",
            "displayValue": "Start recording (mouseflow.start)"
          },
          {
            "value": "stop",
            "displayValue": "Pause recording (mouseflow.stop)"
          },
          {
            "value": "stopSession",
            "displayValue": "End recording (mouseflow.stopSession)"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "start",
        "help": "Start runs before, pause/end after the other actions of this tag.",
        "enablingConditions": [
          {
            "paramName": "recordingControlEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      },
      {
        "type": "CHECKBOX",
        "name": "revenueEnabled",
        "checkboxText": "Revenue event",
        "simpleValueType": true,
        "defaultValue": false,
        "help": "mouseflow.addCustomEvent with checkout-started or order-placed."
      },
      {
        "type": "GROUP",
        "name": "revenueGroup",
        "displayName": "Revenue event",
        "groupStyle": "NO_ZIPPY",
        "subParams": [
          {
            "type": "SELECT",
            "name": "revenueType",
            "displayName": "Event type",
            "macrosInSelect": false,
            "selectItems": [
              {
                "value": "checkout-started",
                "displayValue": "checkout-started"
              },
              {
                "value": "order-placed",
                "displayValue": "order-placed"
              }
            ],
            "simpleValueType": true,
            "defaultValue": "order-placed"
          },
          {
            "type": "RADIO",
            "name": "revenueSource",
            "displayName": "Data source",
            "radioItems": [
              {
                "value": "ga4",
                "displayValue": "GA4 ecommerce object from the dataLayer, overridden by the fields below"
              },
              {
                "value": "manual",
                "displayValue": "Fields below only"
              }
            ],
            "simpleValueType": true,
            "defaultValue": "ga4",
            "help": "GA4 mapping: currency, value → revenue, value + tax + shipping → total, coupon, affiliation, transaction_id → order_id, items → products (item_id, item_name, price, quantity, item_category, item_brand, discount × quantity). GA4 has no checkout ID, so it always has to be set below."
          },
          {
            "type": "CHECKBOX",
            "name": "ga4SkuFromItemId",
            "checkboxText": "Use item_id as SKU",
            "simpleValueType": true,
            "defaultValue": false,
            "enablingConditions": [
              {
                "paramName": "revenueSource",
                "paramValue": "ga4",
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "TEXT",
            "name": "checkoutId",
            "displayName": "Checkout ID",
            "simpleValueType": true,
            "valueHint": "{{Checkout ID}}",
            "help": "Required by Mouseflow. Links checkout-started and order-placed, so both events need the same value. The template does not create or store this ID: use a value your shop already provides, e.g. a cart or checkout ID in the dataLayer. If you persist an ID in the browser yourself (cookie, sessionStorage), consider this in your consent management.",
            "valueValidators": [
              {
                "type": "NON_EMPTY"
              }
            ]
          },
          {
            "type": "TEXT",
            "name": "orderId",
            "displayName": "Order ID",
            "simpleValueType": true,
            "valueHint": "{{Transaction ID}}",
            "help": "Required for order-placed.",
            "enablingConditions": [
              {
                "paramName": "revenueType",
                "paramValue": "order-placed",
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "TEXT",
            "name": "currency",
            "displayName": "Currency",
            "simpleValueType": true,
            "valueHint": "EUR",
            "help": "3-letter ISO 4217 code."
          },
          {
            "type": "TEXT",
            "name": "total",
            "displayName": "Total",
            "simpleValueType": true,
            "help": "Total amount charged incl. tax and shipping."
          },
          {
            "type": "TEXT",
            "name": "revenue",
            "displayName": "Revenue",
            "simpleValueType": true,
            "help": "Revenue, typically before tax and shipping."
          },
          {
            "type": "TEXT",
            "name": "subtotal",
            "displayName": "Subtotal",
            "simpleValueType": true,
            "help": "Subtotal before discounts and tax.",
            "enablingConditions": [
              {
                "paramName": "revenueType",
                "paramValue": "order-placed",
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "TEXT",
            "name": "discount",
            "displayName": "Discount",
            "simpleValueType": true,
            "help": "Total discount."
          },
          {
            "type": "TEXT",
            "name": "coupon",
            "displayName": "Coupon",
            "simpleValueType": true
          },
          {
            "type": "TEXT",
            "name": "affiliation",
            "displayName": "Affiliation",
            "simpleValueType": true
          },
          {
            "type": "TEXT",
            "name": "optionalId",
            "displayName": "Optional ID",
            "simpleValueType": true,
            "help": "Secondary reference ID for internal use.",
            "enablingConditions": [
              {
                "paramName": "revenueType",
                "paramValue": "order-placed",
                "type": "EQUALS"
              }
            ]
          },
          {
            "type": "TEXT",
            "name": "products",
            "displayName": "Products",
            "simpleValueType": true,
            "valueHint": "{{Mouseflow Products}}",
            "help": "Array of objects with product_id, name, price (required) and quantity, sku, category, brand, discount, or the same array as JSON text. Max. 100 items. Replaces the GA4 items."
          }
        ],
        "enablingConditions": [
          {
            "paramName": "revenueEnabled",
            "paramValue": true,
            "type": "EQUALS"
          }
        ]
      }
    ],
    "help": "Actions run in this order: virtual pageview, variables, tags, identify, friction, form event, start, 404, revenue, pause/end. Calls on the mouseflow object are buffered until the tracking script has loaded."
  }
]


___SANDBOXED_JS_FOR_WEB_TEMPLATE___

const addConsentListener = require('addConsentListener');
const callInWindow = require('callInWindow');
const copyFromDataLayer = require('copyFromDataLayer');
const createQueue = require('createQueue');
const encodeUriComponent = require('encodeUriComponent');
const getType = require('getType');
const injectScript = require('injectScript');
const isConsentGranted = require('isConsentGranted');
const JSON = require('JSON');
const logToConsole = require('logToConsole');
const makeInteger = require('makeInteger');
const makeNumber = require('makeNumber');
const makeString = require('makeString');
const Math = require('Math');
const setInWindow = require('setInWindow');
const templateStorage = require('templateStorage');

const mfq = createQueue('_mfq');
const LOG_PREFIX = '[Mouseflow tag]';
const MAX_PRODUCTS = 100;

// templateStorage is shared by all tags built from this template on the same
// page. It keeps the loading state, the consent state and the buffer for
// direct calls on the mouseflow object across tag executions.
const KEY_CONFIGURED = 'configured';
const KEY_LOADED = 'loaded';
const KEY_LISTENER = 'consentListener';
const KEY_STOPPED = 'stoppedByConsent';
const KEY_AUTOSTART_OFF = 'autoStartDisabled';
const KEY_PENDING = 'pendingCalls';

let hasError = false;

/* ---------- helpers ---------- */

function log(msg, value) {
  if (value === undefined) {
    logToConsole(LOG_PREFIX + ' ' + msg);
  } else {
    logToConsole(LOG_PREFIX + ' ' + msg, value);
  }
}

function fail(msg, value) {
  hasError = true;
  log('ERROR: ' + msg, value);
}

// makeString() turns undefined into "undefined"; empty fields must stay empty.
function str(value) {
  return value === undefined || value === null ? '' : makeString(value);
}

function isSet(value) {
  return str(value) !== '';
}

function toNumber(value) {
  if (!isSet(value)) return undefined;
  const n = makeNumber(value);
  // NaN is the only value that is not equal to itself
  return n === n ? n : undefined;
}

function round2(n) {
  return Math.round(n * 100) / 100;
}

function isPositiveInteger(n) {
  return n !== undefined && n > 0 && Math.floor(n) === n;
}

function toArray(value) {
  if (getType(value) === 'array') return value;
  if (getType(value) === 'string' && value.trim() !== '') {
    const parsed = JSON.parse(value);
    if (getType(parsed) === 'array') return parsed;
  }
  return undefined;
}

function isTruthyConsent(value) {
  if (value === true || value === 1) return true;
  const s = str(value).trim().toLowerCase();
  return s === 'true' || s === 'granted' || s === '1' || s === 'yes';
}

function isUpperCaseIsoCode(s) {
  const letters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
  if (getType(s) !== 'string' || s.length !== 3) return false;
  for (let i = 0; i < 3; i++) {
    if (letters.indexOf(s.charAt(i)) < 0) return false;
  }
  return true;
}

/* ---------- direct calls on the mouseflow object ---------- */

// The mouseflow object only exists after the tracking script has loaded.
// Calls are buffered until then and replayed by drainPendingCalls().
function isMouseflowReady() {
  if (templateStorage.getItem(KEY_STOPPED)) return false;
  if (templateStorage.getItem(KEY_LOADED)) return true;
  // Detects a tracking script that was loaded outside of this template.
  return getType(callInWindow('mouseflow.isRecording')) === 'boolean';
}

function invokeMouseflow(method, arg) {
  const path = 'mouseflow.' + method;
  if (arg === undefined) {
    callInWindow(path);
  } else {
    callInWindow(path, arg);
  }
}

function callMouseflow(method, arg) {
  if (isMouseflowReady()) {
    invokeMouseflow(method, arg);
    log('mouseflow.' + method + '() called', arg);
    return;
  }
  const pending = templateStorage.getItem(KEY_PENDING) || [];
  pending.push({ method: method, arg: arg });
  templateStorage.setItem(KEY_PENDING, pending);
  log('mouseflow.' + method + '() buffered until Mouseflow is loaded', arg);
}

function drainPendingCalls() {
  const pending = templateStorage.getItem(KEY_PENDING) || [];
  if (pending.length === 0 || !isMouseflowReady()) return;
  templateStorage.setItem(KEY_PENDING, []);
  pending.forEach(function (call) {
    invokeMouseflow(call.method, call.arg);
    log('buffered mouseflow.' + call.method + '() called', call.arg);
  });
}

/* ---------- initialization ---------- */

function pushConfig(name, value) {
  mfq(['config', name, value]);
  log('config ' + name, value);
}

function prepareInit() {
  if (templateStorage.getItem(KEY_CONFIGURED)) return;
  templateStorage.setItem(KEY_CONFIGURED, true);

  if (data.autoStartDisabled) {
    templateStorage.setItem(KEY_AUTOSTART_OFF, true);
    pushConfig('autoStart', false);
  }
  if (isSet(data.virtualPath)) pushConfig('path', str(data.virtualPath));
  if (isSet(data.htmlDelay)) pushConfig('htmlDelay', makeInteger(data.htmlDelay));
  if (data.autoTaggingDisabled) pushConfig('autoTagging', false);
  if (data.honorDoNotTrack) pushConfig('honorDoNotTrack', true);
  if (data.deadClickDisabled) pushConfig('enableDeadClick', false);

  const identifiers = (data.notFoundIdentifiers || [])
    .map(function (row) { return str(row.identifier); })
    .filter(function (s) { return s !== ''; });
  if (identifiers.length > 0) pushConfig('notFoundIdentifiers', identifiers);

  if (isSet(data.formsConfig)) {
    const forms = toArray(data.formsConfig);
    if (forms) {
      pushConfig('forms', forms);
    } else {
      fail('Advanced form configuration is not an array or valid JSON array', data.formsConfig);
    }
  }

  if (data.crossDomainSupport) setInWindow('mouseflowCrossDomainSupport', true, true);
  if (isSet(data.href)) setInWindow('mouseflowHref', str(data.href), true);
  if (isSet(data.registerSubmitTimeout)) {
    setInWindow('mouseflowRegisterSubmitTimeout', makeInteger(data.registerSubmitTimeout), true);
  }
}

function hasConsent() {
  if (data.consentMode === 'gcm') return isConsentGranted(data.gcmConsentType);
  if (data.consentMode === 'manual') return isTruthyConsent(data.manualConsent);
  return true;
}

function scriptUrl() {
  return 'https://cdn.mouseflow.com/projects/' +
    encodeUriComponent(str(data.websiteId).trim()) + '.js';
}

// Loads the tracking script, or restarts recording after consent was revoked
// and granted again on the same page. done(success) is optional.
function loadOrResume(done) {
  if (templateStorage.getItem(KEY_STOPPED)) {
    templateStorage.setItem(KEY_STOPPED, false);
    if (!templateStorage.getItem(KEY_AUTOSTART_OFF)) {
      invokeMouseflow('start');
      log('consent granted again: mouseflow.start() called');
    }
    drainPendingCalls();
    if (done) done(true);
    return;
  }
  const url = scriptUrl();
  // The cache token makes sure the script is only injected once per page;
  // later calls just get their callbacks once loading has finished.
  injectScript(url, function () {
    if (!templateStorage.getItem(KEY_LOADED)) log('tracking script loaded', url);
    templateStorage.setItem(KEY_LOADED, true);
    drainPendingCalls();
    if (done) done(true);
  }, function () {
    log('ERROR: tracking script could not be loaded', url);
    if (done) done(false);
  }, url);
}

function revokeConsent() {
  if (!templateStorage.getItem(KEY_LOADED) || templateStorage.getItem(KEY_STOPPED)) return;
  if (!data.stopOnRevoke) return;
  invokeMouseflow('stopSession');
  templateStorage.setItem(KEY_STOPPED, true);
  log('consent revoked: mouseflow.stopSession() called');
}

function startInit(done) {
  if (data.consentMode === 'gcm' && !templateStorage.getItem(KEY_LISTENER)) {
    templateStorage.setItem(KEY_LISTENER, true);
    addConsentListener(data.gcmConsentType, function (consentType, granted) {
      if (granted) {
        loadOrResume();
      } else {
        revokeConsent();
      }
    });
  }
  if (hasConsent()) {
    loadOrResume(done);
  } else {
    log('no consent: tracking script not loaded');
    revokeConsent();
    done(true);
  }
}

/* ---------- revenue events ---------- */

function mapGa4Item(item) {
  const quantity = toNumber(item.quantity);
  const discount = toNumber(item.discount);
  return {
    product_id: item.item_id,
    name: item.item_name,
    price: item.price,
    quantity: quantity,
    sku: data.ga4SkuFromItemId ? item.item_id : undefined,
    category: item.item_category,
    brand: item.item_brand,
    discount: discount !== undefined ? round2(discount * (quantity || 1)) : undefined
  };
}

function cleanProduct(p, index) {
  if (!isSet(p.product_id) || !isSet(p.name)) {
    fail('product #' + (index + 1) + ' skipped: product_id and name are required', p);
    return undefined;
  }
  const price = toNumber(p.price);
  if (price === undefined || price < 0) {
    fail('product #' + (index + 1) + ' skipped: price must be a non-negative number', p);
    return undefined;
  }
  const product = {
    product_id: str(p.product_id),
    name: str(p.name),
    price: round2(price)
  };
  const quantity = toNumber(p.quantity);
  if (quantity !== undefined) {
    if (isPositiveInteger(quantity)) {
      product.quantity = quantity;
    } else {
      log('product #' + (index + 1) + ': quantity ignored, not a positive integer', p.quantity);
    }
  }
  if (isSet(p.sku)) product.sku = str(p.sku);
  if (isSet(p.category)) product.category = str(p.category);
  if (isSet(p.brand)) product.brand = str(p.brand);
  const discount = toNumber(p.discount);
  if (discount !== undefined && discount >= 0) product.discount = round2(discount);
  return product;
}

function buildRevenueEvent() {
  const type = data.revenueType;
  const isOrder = type === 'order-placed';
  const ev = { type: type };
  let products;

  if (data.revenueSource === 'ga4') {
    const ec = copyFromDataLayer('ecommerce');
    if (getType(ec) === 'object') {
      const value = toNumber(ec.value);
      const tax = toNumber(ec.tax) || 0;
      const shipping = toNumber(ec.shipping) || 0;
      ev.currency = ec.currency;
      if (value !== undefined) {
        ev.revenue = value;
        ev.total = value + tax + shipping;
      }
      ev.coupon = ec.coupon;
      ev.affiliation = ec.affiliation;
      if (isOrder) ev.order_id = ec.transaction_id;
      if (getType(ec.items) === 'array') {
        products = ec.items.map(mapGa4Item);
        let discountSum = 0;
        products.forEach(function (p) { discountSum += p.discount || 0; });
        if (discountSum > 0) ev.discount = discountSum;
      }
    } else {
      log('no GA4 ecommerce object found in the dataLayer');
    }
  }

  // Explicit fields always override values taken from the dataLayer.
  if (isSet(data.checkoutId)) ev.checkout_id = data.checkoutId;
  if (isSet(data.currency)) ev.currency = data.currency;
  if (isSet(data.total)) ev.total = data.total;
  if (isSet(data.revenue)) ev.revenue = data.revenue;
  if (isSet(data.discount)) ev.discount = data.discount;
  if (isSet(data.coupon)) ev.coupon = data.coupon;
  if (isSet(data.affiliation)) ev.affiliation = data.affiliation;
  if (isOrder) {
    if (isSet(data.orderId)) ev.order_id = data.orderId;
    if (isSet(data.subtotal)) ev.subtotal = data.subtotal;
    if (isSet(data.optionalId)) ev.optional_id = data.optionalId;
  }
  if (isSet(data.products)) {
    products = toArray(data.products);
    if (!products) fail('Products is not an array or valid JSON array', data.products);
  }

  // Validation and normalization according to the Mouseflow JS API docs
  const result = { type: type };
  const missing = [];
  ['checkout_id'].concat(isOrder ? ['order_id'] : []).forEach(function (key) {
    if (isSet(ev[key])) {
      result[key] = str(ev[key]);
    } else {
      missing.push(key);
    }
  });
  const currency = isSet(ev.currency) ? str(ev.currency).trim().toUpperCase() : '';
  if (isUpperCaseIsoCode(currency)) {
    result.currency = currency;
  } else {
    missing.push('currency (3-letter ISO 4217 code)');
  }
  ['total', 'revenue'].forEach(function (key) {
    const n = toNumber(ev[key]);
    if (n === undefined) {
      missing.push(key);
    } else {
      result[key] = round2(n);
    }
  });
  if (missing.length > 0) {
    fail(type + ' not sent, missing or invalid: ' + missing.join(', '), ev);
    return undefined;
  }

  ['subtotal', 'discount'].forEach(function (key) {
    const n = toNumber(ev[key]);
    if (n !== undefined && n >= 0) result[key] = round2(n);
  });
  ['coupon', 'affiliation', 'optional_id'].forEach(function (key) {
    if (isSet(ev[key])) result[key] = str(ev[key]);
  });

  if (products && products.length > 0) {
    if (products.length > MAX_PRODUCTS) {
      log('more than ' + MAX_PRODUCTS + ' products, list truncated', products.length);
      products = products.slice(0, MAX_PRODUCTS);
    }
    const cleaned = [];
    products.forEach(function (p, i) {
      const product = getType(p) === 'object' ? cleanProduct(p, i) : undefined;
      if (product) cleaned.push(product);
    });
    if (cleaned.length > 0) result.products = cleaned;
  }
  return result;
}

/* ---------- actions ---------- */

function runQueueActions() {
  if (data.pageviewEnabled) {
    const path = str(data.pageviewPath);
    mfq(['newPageView', path]);
    log('newPageView', path);
  }

  if (data.variablesEnabled) {
    (data.variables || []).forEach(function (row) {
      const key = str(row.key);
      if (key === '') return;
      const value = str(row.value);
      if (row.keep === 'yes') {
        mfq(['setVariable', key, value, 'session', false]);
      } else {
        mfq(['setVariable', key, value]);
      }
      log('setVariable ' + key, value);
    });
  }

  if (data.tagsEnabled) {
    (data.tags || []).forEach(function (row) {
      const tag = str(row.tag);
      if (tag === '') return;
      mfq(['tag', tag]);
      log('tag', tag);
    });
  }

  if (data.identifyEnabled) {
    if (isSet(data.identifyValue)) {
      mfq(['identify', str(data.identifyValue)]);
      log('identify', data.identifyValue);
    } else {
      log('identify skipped: empty value');
    }
  }

  if (data.frictionEnabled) {
    const score = toNumber(data.frictionScore);
    if (score !== undefined && Math.floor(score) === score) {
      mfq(['addFriction', score, str(data.frictionName)]);
      log('addFriction ' + score, data.frictionName);
    } else {
      fail('friction score must be an integer', data.frictionScore);
    }
  }

  if (data.formEventEnabled) {
    if (isSet(data.formId)) {
      mfq([data.formEventType, str(data.formId)]);
      log(data.formEventType, data.formId);
    } else {
      log(data.formEventType + ' skipped: empty form ID');
    }
  }
}

function runDirectActions() {
  const command = data.recordingControlEnabled ? data.recordingCommand : undefined;

  if (command === 'start') callMouseflow('start');
  if (data.notFoundEnabled) callMouseflow('pageNotFound');
  if (data.revenueEnabled) {
    const ev = buildRevenueEvent();
    if (ev) callMouseflow('addCustomEvent', ev);
  }
  if (command === 'stop' || command === 'stopSession') callMouseflow(command);
}

/* ---------- main ---------- */

if (data.initEnabled) prepareInit();
runQueueActions();
runDirectActions();

if (data.initEnabled) {
  startInit(function (success) {
    if (success && !hasError) {
      data.gtmOnSuccess();
    } else {
      data.gtmOnFailure();
    }
  });
} else {
  drainPendingCalls();
  if (hasError) {
    data.gtmOnFailure();
  } else {
    data.gtmOnSuccess();
  }
}


___WEB_PERMISSIONS___

[
  {
    "instance": {
      "key": {
        "publicId": "logging",
        "versionId": "1"
      },
      "param": [
        {
          "key": "environments",
          "value": {
            "type": 1,
            "string": "debug"
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "access_globals",
        "versionId": "1"
      },
      "param": [
        {
          "key": "keys",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "_mfq"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "mouseflowCrossDomainSupport"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "mouseflowHref"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "mouseflowRegisterSubmitTimeout"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "mouseflow.isRecording"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "mouseflow.start"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "mouseflow.stop"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "mouseflow.stopSession"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "mouseflow.pageNotFound"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "mouseflow.addCustomEvent"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "inject_script",
        "versionId": "1"
      },
      "param": [
        {
          "key": "urls",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "https://cdn.mouseflow.com/projects/*"
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "access_consent",
        "versionId": "1"
      },
      "param": [
        {
          "key": "consentTypes",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "analytics_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "ad_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "functionality_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "personalization_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "security_storage"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "ad_user_data"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "ad_personalization"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "read_data_layer",
        "versionId": "1"
      },
      "param": [
        {
          "key": "allowedKeys",
          "value": {
            "type": 1,
            "string": "specific"
          }
        },
        {
          "key": "keyPatterns",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "ecommerce"
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "access_template_storage",
        "versionId": "1"
      },
      "param": []
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  }
]


___TESTS___

scenarios:
- name: Init loads the script after the config and reports success
  code: |-
    runCode(initData);

    assertThat(pushes).isEqualTo([
      ['config', 'autoStart', false],
      ['config', 'path', '/virtual/start'],
      ['config', 'htmlDelay', 1500],
      ['config', 'notFoundIdentifiers', ['Seite nicht gefunden']]
    ]);
    assertThat(injected).isEqualTo(['https://cdn.mouseflow.com/projects/abc-123.js']);
    assertApi('setInWindow').wasCalledWith('mouseflowCrossDomainSupport', true, true);
    assertApi('gtmOnSuccess').wasCalled();
    assertApi('gtmOnFailure').wasNotCalled();
- name: Init reports failure if the script cannot be loaded
  code: |-
    mock('injectScript', function (url, onSuccess, onFailure) {
      onFailure();
    });

    runCode(initData);

    assertApi('gtmOnFailure').wasCalled();
    assertApi('gtmOnSuccess').wasNotCalled();
- name: GCM without consent does not load the script
  code: |-
    initData.consentMode = 'gcm';
    initData.gcmConsentType = 'analytics_storage';
    mock('isConsentGranted', function (type) {
      return false;
    });

    runCode(initData);

    assertThat(injected).isEqualTo([]);
    assertApi('addConsentListener').wasCalled();
    assertApi('gtmOnSuccess').wasCalled();
- name: GCM consent granted later loads the script via the listener
  code: |-
    initData.consentMode = 'gcm';
    initData.gcmConsentType = 'analytics_storage';
    let listener;
    mock('isConsentGranted', function (type) {
      return false;
    });
    mock('addConsentListener', function (type, fn) {
      listener = fn;
    });

    runCode(initData);
    assertThat(injected).isEqualTo([]);

    listener('analytics_storage', true);
    assertThat(injected).isEqualTo(['https://cdn.mouseflow.com/projects/abc-123.js']);
- name: Manual consent "granted" loads the script
  code: |-
    initData.consentMode = 'manual';
    initData.manualConsent = 'granted';

    runCode(initData);

    assertThat(injected).isEqualTo(['https://cdn.mouseflow.com/projects/abc-123.js']);
- name: Manual consent "false" does not load the script
  code: |-
    initData.consentMode = 'manual';
    initData.manualConsent = 'false';

    runCode(initData);

    assertThat(injected).isEqualTo([]);
    assertApi('gtmOnSuccess').wasCalled();
- name: Queue actions run in the documented order
  code: |-
    runCode({
      pageviewEnabled: true,
      pageviewPath: '/step-2',
      variablesEnabled: true,
      variables: [{key: 'plan', value: 'pro', keep: 'yes'}, {key: 'ab', value: 'B', keep: 'no'}],
      tagsEnabled: true,
      tags: [{tag: 'newsletter'}],
      identifyEnabled: true,
      identifyValue: 'u-42',
      frictionEnabled: true,
      frictionScore: '3',
      frictionName: 'form error',
      formEventEnabled: true,
      formEventType: 'formSubmitFailure',
      formId: '#contact'
    });

    assertThat(pushes).isEqualTo([
      ['newPageView', '/step-2'],
      ['setVariable', 'plan', 'pro', 'session', false],
      ['setVariable', 'ab', 'B'],
      ['tag', 'newsletter'],
      ['identify', 'u-42'],
      ['addFriction', 3, 'form error'],
      ['formSubmitFailure', '#contact']
    ]);
    assertApi('gtmOnSuccess').wasCalled();
- name: Invalid friction score fails the tag
  code: |-
    runCode({frictionEnabled: true, frictionScore: '2.5', frictionName: 'x'});

    assertThat(pushes).isEqualTo([]);
    assertApi('gtmOnFailure').wasCalled();
- name: Direct calls are buffered while Mouseflow is not loaded
  code: |-
    runCode({notFoundEnabled: true});

    assertThat(directCalls).isEqualTo([]);
    assertApi('gtmOnSuccess').wasCalled();
- name: Direct calls run immediately when Mouseflow is loaded
  code: |-
    mouseflowLoaded = true;

    runCode({notFoundEnabled: true, recordingControlEnabled: true, recordingCommand: 'stopSession'});

    assertThat(directCalls).isEqualTo([['mouseflow.pageNotFound'], ['mouseflow.stopSession']]);
- name: Revenue event from GA4 ecommerce data
  code: |-
    mouseflowLoaded = true;
    mock('copyFromDataLayer', function (key) {
      return {
        transaction_id: 'T-1',
        currency: 'eur',
        value: 89.99,
        tax: 7,
        shipping: 3.01,
        coupon: 'SAVE10',
        items: [
          {item_id: 'P1', item_name: 'Widget', price: 49.99, quantity: 2, item_brand: 'Acme', discount: 2.5},
          {item_name: 'No ID', price: 1}
        ]
      };
    });

    runCode({
      revenueEnabled: true,
      revenueType: 'order-placed',
      revenueSource: 'ga4',
      checkoutId: 'C-1',
      affiliation: 'Shop'
    });

    assertThat(directCalls).isEqualTo([['mouseflow.addCustomEvent', {
      type: 'order-placed',
      checkout_id: 'C-1',
      order_id: 'T-1',
      currency: 'EUR',
      total: 100,
      revenue: 89.99,
      discount: 5,
      coupon: 'SAVE10',
      affiliation: 'Shop',
      products: [{product_id: 'P1', name: 'Widget', price: 49.99, quantity: 2, brand: 'Acme', discount: 5}]
    }]]);
    // the item without item_id is skipped and reported
    assertApi('gtmOnFailure').wasCalled();
- name: Revenue event without checkout ID is not sent
  code: |-
    mouseflowLoaded = true;

    runCode({
      revenueEnabled: true,
      revenueType: 'checkout-started',
      revenueSource: 'manual',
      currency: 'EUR',
      total: '10',
      revenue: '8'
    });

    assertThat(directCalls).isEqualTo([]);
    assertApi('gtmOnFailure').wasCalled();
- name: Manual revenue event with products as JSON text
  code: |-
    mouseflowLoaded = true;

    runCode({
      revenueEnabled: true,
      revenueType: 'checkout-started',
      revenueSource: 'manual',
      checkoutId: 'C-2',
      currency: 'USD',
      total: '12.5',
      revenue: '10',
      products: '[{"product_id":"A","name":"Alpha","price":"10","quantity":"1"}]'
    });

    assertThat(directCalls).isEqualTo([['mouseflow.addCustomEvent', {
      type: 'checkout-started',
      checkout_id: 'C-2',
      currency: 'USD',
      total: 12.5,
      revenue: 10,
      products: [{product_id: 'A', name: 'Alpha', price: 10, quantity: 1}]
    }]]);
    assertApi('gtmOnSuccess').wasCalled();
- name: Buffered direct calls are sent once the script has loaded
  code: |-
    initData.notFoundEnabled = true;

    runCode(initData);

    assertThat(directCalls).isEqualTo([['mouseflow.pageNotFound']]);
    assertApi('gtmOnSuccess').wasCalled();
- name: Revoked consent ends the recording, granted again restarts it
  code: |-
    initData.consentMode = 'gcm';
    initData.gcmConsentType = 'analytics_storage';
    initData.autoStartDisabled = false;
    let listener;
    mock('isConsentGranted', function (type) {
      return true;
    });
    mock('addConsentListener', function (type, fn) {
      listener = fn;
    });

    runCode(initData);
    listener('analytics_storage', false);
    runCode({notFoundEnabled: true});
    assertThat(directCalls).isEqualTo([['mouseflow.stopSession']]);

    listener('analytics_storage', true);
    assertThat(directCalls).isEqualTo([
      ['mouseflow.stopSession'],
      ['mouseflow.start'],
      ['mouseflow.pageNotFound']
    ]);
setup: |-
  // templateStorage is shared per page; every scenario starts without state
  const templateStorage = require('templateStorage');
  templateStorage.clear();

  let pushes = [];
  let injected = [];
  let directCalls = [];
  let mouseflowLoaded = false;

  const initData = {
    initEnabled: true,
    websiteId: 'abc-123',
    consentMode: 'none',
    stopOnRevoke: true,
    autoStartDisabled: true,
    virtualPath: '/virtual/start',
    htmlDelay: '1500',
    notFoundIdentifiers: [{identifier: 'Seite nicht gefunden'}],
    crossDomainSupport: true
  };

  mock('createQueue', function (name) {
    return function (cmd) {
      pushes.push(cmd);
    };
  });

  mock('injectScript', function (url, onSuccess, onFailure, cacheToken) {
    injected.push(url);
    onSuccess();
  });

  mock('callInWindow', function (path, arg) {
    if (path === 'mouseflow.isRecording') {
      return mouseflowLoaded ? true : undefined;
    }
    directCalls.push(arg === undefined ? [path] : [path, arg]);
  });


___NOTES___

Source: https://github.com/mbaersch/mouseflow-tag
