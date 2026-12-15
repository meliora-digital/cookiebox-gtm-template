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
    "displayName": "CookieBox.sk CMP",
    "categories": [
        "UTILITY"
    ],
    "brand": {
        "id": "github.com_meliora-digital",
        "displayName": "CookieBox"
    },
    "description": "Sets Google Consent Mode v2 defaults (denied), restores the visitor's stored choice and loads the CookieBox consent banner. Fire on Consent Initialization – All Pages.",
    "containerContexts": [
        "WEB"
    ]
}


___TEMPLATE_PARAMETERS___

[
    {
        "type": "TEXT",
        "name": "siteId",
        "displayName": "Site ID",
        "simpleValueType": true,
        "help": "Your site ID from the CookieBox dashboard (cmp_…), shown under Installation.",
        "valueValidators": [
            {
                "type": "NON_EMPTY"
            },
            {
                "type": "REGEX",
                "args": [
                    "^cmp_[a-z0-9]{12}$"
                ]
            }
        ]
    },
    {
        "type": "SIMPLE_TABLE",
        "name": "defaultConsent",
        "displayName": "Default consent settings",
        "help": "Optional. Each row is a default for regions (comma-separated country codes, \"EEA\" = EU/EEA + UK + CH, empty or \"All\" = everywhere). Empty table: necessary and functional granted, everything else denied (per the option above).",
        "simpleTableColumns": [
            {
                "name": "ad_storage",
                "displayName": "ad_storage",
                "type": "SELECT",
                "selectItems": [
                    {
                        "value": "granted",
                        "displayValue": "Granted"
                    },
                    {
                        "value": "denied",
                        "displayValue": "Denied"
                    }
                ],
                "defaultValue": "denied"
            },
            {
                "name": "analytics_storage",
                "displayName": "analytics_storage",
                "type": "SELECT",
                "selectItems": [
                    {
                        "value": "granted",
                        "displayValue": "Granted"
                    },
                    {
                        "value": "denied",
                        "displayValue": "Denied"
                    }
                ],
                "defaultValue": "denied"
            },
            {
                "name": "ad_user_data",
                "displayName": "ad_user_data",
                "type": "SELECT",
                "selectItems": [
                    {
                        "value": "granted",
                        "displayValue": "Granted"
                    },
                    {
                        "value": "denied",
                        "displayValue": "Denied"
                    }
                ],
                "defaultValue": "denied"
            },
            {
                "name": "ad_personalization",
                "displayName": "ad_personalization",
                "type": "SELECT",
                "selectItems": [
                    {
                        "value": "granted",
                        "displayValue": "Granted"
                    },
                    {
                        "value": "denied",
                        "displayValue": "Denied"
                    }
                ],
                "defaultValue": "denied"
            },
            {
                "name": "functionality_storage",
                "displayName": "functionality_storage",
                "type": "SELECT",
                "selectItems": [
                    {
                        "value": "granted",
                        "displayValue": "Granted"
                    },
                    {
                        "value": "denied",
                        "displayValue": "Denied"
                    }
                ],
                "defaultValue": "granted"
            },
            {
                "name": "personalization_storage",
                "displayName": "personalization_storage",
                "type": "SELECT",
                "selectItems": [
                    {
                        "value": "granted",
                        "displayValue": "Granted"
                    },
                    {
                        "value": "denied",
                        "displayValue": "Denied"
                    }
                ],
                "defaultValue": "denied"
            },
            {
                "name": "security_storage",
                "displayName": "security_storage",
                "type": "SELECT",
                "selectItems": [
                    {
                        "value": "granted",
                        "displayValue": "Granted"
                    },
                    {
                        "value": "denied",
                        "displayValue": "Denied"
                    }
                ],
                "defaultValue": "granted"
            },
            {
                "name": "region",
                "displayName": "Regions",
                "type": "TEXT",
                "defaultValue": ""
            }
        ],
        "newRowButtonText": "Add setting"
    },
    {
        "type": "SELECT",
        "name": "geo",
        "displayName": "Where consent is required",
        "simpleValueType": true,
        "selectItems": [
            {
                "value": "all",
                "displayValue": "Everywhere (recommended)"
            },
            {
                "value": "eea",
                "displayValue": "Only EU/EEA, United Kingdom and Switzerland"
            }
        ],
        "defaultValue": "all",
        "help": "Outside the selected regions Google tags get consent granted by default."
    },
    {
        "type": "TEXT",
        "name": "waitForUpdate",
        "displayName": "wait_for_update (ms)",
        "simpleValueType": true,
        "defaultValue": "500",
        "valueValidators": [
            {
                "type": "NON_NEGATIVE_NUMBER"
            }
        ]
    },
    {
        "type": "CHECKBOX",
        "name": "adsDataRedaction",
        "checkboxText": "ads_data_redaction (recommended)",
        "simpleValueType": true,
        "defaultValue": true
    },
    {
        "type": "CHECKBOX",
        "name": "urlPassthrough",
        "checkboxText": "url_passthrough",
        "simpleValueType": true,
        "defaultValue": false
    }
]


___SANDBOXED_JS_FOR_WEB_TEMPLATE___

const setDefaultConsentState = require('setDefaultConsentState');
const updateConsentState = require('updateConsentState');
const getCookieValues = require('getCookieValues');
const injectScript = require('injectScript');
const gtagSet = require('gtagSet');
const setInWindow = require('setInWindow');
const makeInteger = require('makeInteger');
const logToConsole = require('logToConsole');
const JSON = require('JSON');
const getType = require('getType');
const callInWindow = require('callInWindow');

const COOKIE_NAME = 'cmp_consent';
const LOADER_BASE = 'https://cdn.cookiebox.sk/s/';
const SITE_ID_LENGTH = 16;
const EEA_REGIONS = ['AT', 'BE', 'BG', 'HR', 'CY', 'CZ', 'DK', 'EE', 'FI', 'FR', 'DE', 'GR', 'HU', 'IE', 'IT', 'LV', 'LT', 'LU', 'MT', 'NL', 'PL', 'PT', 'RO', 'SK', 'SI', 'ES', 'SE', 'IS', 'LI', 'NO', 'GB', 'CH'];

const FUNCTIONALITY_DEFAULT = 'granted';
const CONSENT_TYPES = ['ad_storage', 'analytics_storage', 'ad_user_data', 'ad_personalization', 'functionality_storage', 'personalization_storage', 'security_storage'];
const waitForUpdate = makeInteger(data.waitForUpdate) || 500;

const toState = (value) => value === 1 ? 'granted' : 'denied';

// Visitor's decision in the banner: the banner calls this listener; consent is updated through the
// template API (Google advises against gtag consent commands in CMP templates).
const onUserConsent = (consent) => {
  if (getType(consent) !== 'object') return;
  const update = {};
  CONSENT_TYPES.forEach((type) => {
    if (consent[type] === 'granted' || consent[type] === 'denied') update[type] = consent[type];
  });
  updateConsentState(update);
};

// "SK, CZ" / "EEA" / "All" -> list of region codes (empty = everywhere).
const regionsOf = (text) => {
  const out = [];
  (text || '').split(',').forEach((part) => {
    const code = part.trim().toUpperCase();
    if (code === '' || code === 'ALL') return;
    if (code === 'EEA') {
      EEA_REGIONS.forEach((region) => out.push(region));
      return;
    }
    out.push(code);
  });
  return out;
};

// 1) Defaults first – before any other tag can fire.
const rows = getType(data.defaultConsent) === 'array' ? data.defaultConsent : [];
rows.forEach((row) => {
  const state = { wait_for_update: waitForUpdate };
  CONSENT_TYPES.forEach((type) => { state[type] = row[type] === 'granted' ? 'granted' : 'denied'; });
  const regions = regionsOf(row.region);
  if (regions.length > 0) state.region = regions;
  setDefaultConsentState(state);
});
if (rows.length === 0 && data.geo === 'eea') {
  // Outside EU/EEA/UK/CH: granted by default; the region-specific default below wins inside.
  setDefaultConsentState({
    ad_storage: 'granted', analytics_storage: 'granted', ad_user_data: 'granted',
    ad_personalization: 'granted', functionality_storage: 'granted', personalization_storage: 'granted',
    security_storage: 'granted'
  });
}
const defaults = {
  ad_storage: 'denied',
  analytics_storage: 'denied',
  ad_user_data: 'denied',
  ad_personalization: 'denied',
  functionality_storage: FUNCTIONALITY_DEFAULT,
  personalization_storage: 'denied',
  security_storage: 'granted',
  wait_for_update: waitForUpdate
};
if (data.geo === 'eea') {
  defaults.region = EEA_REGIONS;
}
if (rows.length === 0) setDefaultConsentState(defaults);
gtagSet({
  ads_data_redaction: data.adsDataRedaction === true,
  url_passthrough: data.urlPassthrough === true
});

// 2) Load the banner (site loader + core) right away, so nothing below can keep it from showing.
const siteId = data.siteId || '';
const siteIdValid = siteId.indexOf('cmp_') === 0 && siteId.length === SITE_ID_LENGTH;
if (siteIdValid) {
  // The site loader defines __cmp_addConsentListener; register once it has run.
  injectScript(LOADER_BASE + siteId + '.js', () => {
    callInWindow('__cmp_addConsentListener', onUserConsent);
  }, () => logToConsole('CMP: loader could not be loaded'), 'cmp-loader');
}
// The loader runs asynchronously, after this flag is set.
setInWindow('__cmp_default', true, true);

// 3) Returning visitor: restore stored consent synchronously (no network wait).
const raw = getCookieValues(COOKIE_NAME)[0];
const stored = raw ? JSON.parse(raw) : undefined;
if (getType(stored) === 'object' && stored.v === 1 && getType(stored.c) === 'object') {
  // Only the categories the site asks about (the cookie stores just those).
  const update = {};
  if (getType(stored.c.analytics) === 'number') update.analytics_storage = toState(stored.c.analytics);
  if (getType(stored.c.marketing) === 'number') {
    update.ad_storage = toState(stored.c.marketing);
    update.ad_user_data = toState(stored.c.marketing);
    update.ad_personalization = toState(stored.c.marketing);
  }
  if (getType(stored.c.preferences) === 'number') {
    update.functionality_storage = toState(stored.c.preferences);
    update.personalization_storage = toState(stored.c.preferences);
  }
  updateConsentState(update);
}

if (siteIdValid) {
  data.gtmOnSuccess();
} else {
  logToConsole('CMP: invalid Site ID', siteId);
  data.gtmOnFailure();
}


___WEB_PERMISSIONS___

[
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
                                        "string": "ad_storage"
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
                                        "boolean": true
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
                                        "boolean": true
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
                                        "boolean": true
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
                                        "boolean": true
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
                                        "boolean": true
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
                "publicId": "get_cookies",
                "versionId": "1"
            },
            "param": [
                {
                    "key": "cookieAccess",
                    "value": {
                        "type": 1,
                        "string": "specific"
                    }
                },
                {
                    "key": "cookieNames",
                    "value": {
                        "type": 2,
                        "listItem": [
                            {
                                "type": 1,
                                "string": "cmp_consent"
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
                                "string": "https://cdn.cookiebox.sk/"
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
                "publicId": "write_data_layer",
                "versionId": "1"
            },
            "param": [
                {
                    "key": "keyPatterns",
                    "value": {
                        "type": 2,
                        "listItem": [
                            {
                                "type": 1,
                                "string": "ads_data_redaction"
                            },
                            {
                                "type": 1,
                                "string": "url_passthrough"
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
                                        "string": "__cmp_default"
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
                                        "string": "__cmp_addConsentListener"
                                    },
                                    {
                                        "type": 8,
                                        "boolean": true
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
    }
]


___TESTS___

scenarios:
- name: Sets denied defaults and loads the banner
  code: |-
    mock('injectScript', (url, onSuccess) => { onSuccess(); });
    runCode(mockData);
    assertApi('setDefaultConsentState').wasCalled();
    assertApi('injectScript').wasCalled();
    assertApi('gtmOnSuccess').wasCalled();
- name: Invalid Site ID loads nothing and fails
  code: |-
    mockData.siteId = 'wrong';
    runCode(mockData);
    assertApi('injectScript').wasNotCalled();
    assertApi('gtmOnFailure').wasCalled();
- name: Returning visitor consent is restored before tags fire
  code: |-
    mock('getCookieValues', ['{"v":1,"r":1,"t":1,"c":{"analytics":1,"marketing":0,"preferences":0}}']);
    mock('injectScript', (url, onSuccess) => { onSuccess(); });
    runCode(mockData);
    assertApi('updateConsentState').wasCalled();
    assertApi('gtmOnSuccess').wasCalled();
- name: Broken consent cookie is ignored and the banner still loads
  code: |-
    mock('getCookieValues', ['not json']);
    mock('injectScript', (url, onSuccess) => { onSuccess(); });
    runCode(mockData);
    assertApi('updateConsentState').wasNotCalled();
    assertApi('injectScript').wasCalled();
    assertApi('gtmOnSuccess').wasCalled();
- name: Default consent table sets one default per row (EEA expands to countries)
  code: |-
    mockData.defaultConsent = [
      {ad_storage: 'granted', analytics_storage: 'granted', ad_user_data: 'granted', ad_personalization: 'granted', functionality_storage: 'granted', personalization_storage: 'granted', security_storage: 'granted', region: ''},
      {ad_storage: 'denied', analytics_storage: 'denied', ad_user_data: 'denied', ad_personalization: 'denied', functionality_storage: 'granted', personalization_storage: 'denied', security_storage: 'granted', region: 'EEA'}
    ];
    mock('injectScript', (url, onSuccess) => { onSuccess(); });
    runCode(mockData);
    assertApi('setDefaultConsentState').wasCalled();
    assertApi('gtmOnSuccess').wasCalled();
- name: Stored consent without preferences leaves functionality_storage alone
  code: |-
    mock('getCookieValues', ['{"v":1,"r":1,"t":1,"c":{"analytics":1,"marketing":0}}']);
    mock('injectScript', (url, onSuccess) => { onSuccess(); });
    runCode(mockData);
    assertApi('updateConsentState').wasCalledWith({analytics_storage: 'granted', ad_storage: 'denied', ad_user_data: 'denied', ad_personalization: 'denied'});
    assertApi('gtmOnSuccess').wasCalled();
- name: Banner decision updates consent through the template API
  code: |-
    mock('injectScript', (url, onSuccess) => { onSuccess(); });
    mock('callInWindow', (name, listener) => { listener({analytics_storage: 'granted', ad_storage: 'denied', foo: 'granted'}); });
    runCode(mockData);
    assertApi('callInWindow').wasCalled();
    assertApi('updateConsentState').wasCalledWith({analytics_storage: 'granted', ad_storage: 'denied'});
    assertApi('gtmOnSuccess').wasCalled();
- name: EU-only mode sets a region-specific default
  code: |-
    mockData.geo = 'eea';
    mock('injectScript', (url, onSuccess) => { onSuccess(); });
    runCode(mockData);
    assertApi('setDefaultConsentState').wasCalled();
    assertApi('gtmOnSuccess').wasCalled();
setup: |-
  const mockData = {
    siteId: 'cmp_abcdefghijkl',
    geo: 'all',
    waitForUpdate: '500',
    adsDataRedaction: true,
    urlPassthrough: false
  };


___NOTES___

Created by CookieBox (https://cookiebox.sk).
