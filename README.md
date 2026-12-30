<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=topreality-scraper"><img src="images/banner.png" alt="Top Reality Scraper API by Piloterr – scrape Top Reality data as JSON" width="100%"></a>
</p>

# Top Reality Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=topreality-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Top Reality Scraper API** lets you extract public data from Top Reality as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Top Reality Property API** — Read one TopReality.sk property listing: price, price per square metre, area, location, description, photos and agency name.
- **Top Reality Search API** — Search property listings on TopReality.sk by keyword or search URL, with price, area, location, category and agency.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Top Reality Property API](#top-reality-property-api) | `/v2/topreality/property` | 100 | Read one TopReality.sk property listing |
| [Top Reality Search API](#top-reality-search-api) | `/v2/topreality/search` | 100 | Search property listings on TopReality.sk by keyword or search URL, with price, area, location, category and agency. |

## Table of contents

- [How it works](#how-it-works)
- [Top Reality Property API](#top-reality-property-api)
- [Top Reality Search API](#top-reality-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=topreality-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Top Reality Property API

Read one TopReality.sk property listing: price, price per square metre, area, location, description, photos and agency name.

`GET | POST https://api.piloterr.com/v2/topreality/property` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Top Reality property URL ending in -rID.html. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/topreality/property",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.topreality.sk/posledny-byt-na-predaj-teraz-za-mimoriadne-vyhodnu-cenu-galanta-r-centrum-r9232373.html",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type TopRealityProperty = {
  id?: string;
  url?: string;
  area?: number;
  name?: string;
  floor?: string;
  image?: string;
  price?: number;
  images?: string[];
  address?: unknown;
  category?: string;
  location?: string;
  material?: string;
  condition?: string;
  attributes?: {
    name?: string;
    value?: string;
  }[];
  offer_type?: string;
  updated_at?: string;
  agency_name?: string;
  description?: string;
  price_display?: string;
  price_per_sqm?: number;
  price_per_sqm_display?: string;
};

const params = new URLSearchParams({
  "query": "https://www.topreality.sk/posledny-byt-na-predaj-teraz-za-mimoriadne-vyhodnu-cenu-galanta-r-centrum-r9232373.html",
});

const response = await fetch(`https://api.piloterr.com/v2/topreality/property?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as TopRealityProperty;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/topreality/property
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.topreality.sk/posledny-byt-na-predaj-teraz-za-mimoriadne-vyhodnu-cenu-galanta-r-centrum-r9232373.html"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "9452310",
  "url": "https://www.topreality.sk/priestranny-2-izbovy-byt-s-balkonom-na-nabreznej-ulici-v-novych-zamkoch-r9452310.html",
  "area": 65,
  "name": "Priestranný 2-izbový byt s balkónom na Nábrežnej ulici v Nových Zámkoch",
  "floor": "6 / 12",
  "image": "https://www.topreality.sk/topfoto/t/945/9452310-1-18.jpg?1798484161",
  "price": 118000,
  "images": [
    "https://www.topreality.sk/topfoto/t/945/9452310-1-18.jpg?1798484161",
    "https://www.topreality.sk/topfoto/t/945/9452310-2-7.jpg?1798484161"
  ],
  "address": null,
  "category": "2 izbový byt",
  "location": "Nové Zámky",
  "material": "panel",
  "condition": "čiastočná rekonštrukcia",
  "attributes": [
    {
      "name": "Lokalita",
      "value": "Nové Zámky"
    },
    {
      "name": "Aktualizácia",
      "value": "28.12.2026 19:56:01"
    }
  ],
  "offer_type": "predám",
  "updated_at": "2026-12-28T19:56:01",
  "agency_name": "A-Z Reality, s.r.o.",
  "description": "Hľadáte byt, ktorý si môžete zariadiť podľa vlastného vkusu?\nNa Nábrežnej ulici v Nových Zámkoch vám ponúkame 2-izbový byt s praktickou d…",
  "price_display": "118 000 €",
  "price_per_sqm": 1815,
  "price_per_sqm_display": "1 815 €/m²"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Listing number. |
| `url` | string | Listing URL. |
| `area` | integer | Area in square metres. |
| `name` | string | Listing title. |
| `floor` | string | Floor, or null. |
| `image` | string | Main photo URL. |
| `price` | integer | Price in euros. |
| `images` | string[] | Photo URLs. |
| `address` | null | Street address, or null. |
| `category` | string | Property category. |
| `location` | string | Location of the property. |
| `material` | string | Building material, or null. |
| `condition` | string | Condition of the property. |
| `attributes[]` | object[] | Listing attributes, each with name and value. |
| `attributes[].name` | string |  |
| `attributes[].value` | string |  |
| `offer_type` | string | Offer type, for example sale. |
| `updated_at` | string | Last update date of the listing. |
| `agency_name` | string | Name of the agency. |
| `description` | string | Listing description. |
| `price_display` | string | Price as shown on the page. |
| `price_per_sqm` | integer | Price per square metre. |
| `price_per_sqm_display` | string | Price per square metre as shown. |

## Top Reality Search API

Search property listings on TopReality.sk by keyword or search URL, with price, area, location, category and agency.

`GET | POST https://api.piloterr.com/v2/topreality/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A keyword, or a TopReality.sk search URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/topreality/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "byt Nitra",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type TopRealitySearch = {
  results?: {
    id?: string;
    url?: string;
    area?: number;
    name?: string;
    image?: string;
    price?: number;
    category?: string;
    location?: string;
    posted_at?: string;
    agency_name?: string;
    price_display?: string;
    price_per_sqm?: number;
    price_per_sqm_display?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: unknown;
  };
};

const params = new URLSearchParams({
  "query": "byt Nitra",
});

const response = await fetch(`https://api.piloterr.com/v2/topreality/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as TopRealitySearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/topreality/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "byt Nitra"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "9439689",
      "url": "https://www.topreality.sk/na-predaj-2-izbovy-byt-nitra-centrum-r9439689.html",
      "area": 41,
      "name": "Na predaj 2-izbový byt Nitra_Centrum",
      "image": "https://www.topreality.sk/topfoto/t/943/9439689-1-5.jpg?1798408322",
      "price": 146900,
      "category": "2 izbový byt",
      "location": "Nitra",
      "posted_at": "2026-12-27",
      "agency_name": "Olins, s.r.o.",
      "price_display": "146 900 €",
      "price_per_sqm": 3545.74,
      "price_per_sqm_display": "3 545,74 €/m²"
    },
    {
      "id": "9404650",
      "url": "https://www.topreality.sk/2-izbovy-byt-nitra-klokocina-id-011-112-visk-r9404650.html",
      "area": null,
      "name": "2 izbový byt Nitra Klokočina ID-011-112-VISK",
      "image": "https://www.topreality.sk/topfoto/t/940/9404650-1-5.jpg?1798475164",
      "price": 172000,
      "category": "2 izbový byt",
      "location": "Jurkovičova, Nitra",
      "posted_at": "2026-12-28",
      "agency_name": "BeMi realitná kancelária",
      "price_display": "172 000 €",
      "price_per_sqm": null,
      "price_per_sqm_display": null
    }
  ],
  "pagination": {
    "next": "https://www.topreality.sk/vyhladavanie-nehnutelnosti-2.html?q=byt+Nitra&n_search=search",
    "page": 1,
    "per_page": 16,
    "total_pages": 2,
    "total_results": null
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Listings of the page: id, name, url, price, price_display, price_per_sqm, price_per_sqm_display, area, location, category, posted_at, image and agency_name. |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].area` | integer |  |
| `results[].name` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].category` | string |  |
| `results[].location` | string |  |
| `results[].posted_at` | string |  |
| `results[].agency_name` | string |  |
| `results[].price_display` | string |  |
| `results[].price_per_sqm` | number |  |
| `results[].price_per_sqm_display` | string |  |
| `pagination` | object | page, per_page (listings returned), total_results (null), total_pages and next, the URL of the following page or null. |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | null |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Property | Search |
|---|---|---|
| cURL (Bash) | [`property`](examples/curl/property.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`property`](examples/php/property.php) | [`search`](examples/php/search.php) |
| C# | [`property`](examples/csharp/Property.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`property`](examples/go/property.go) | [`search`](examples/go/search.go) |
| Java | [`property`](examples/java/PropertyExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`property`](examples/ruby/property.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`property`](examples/nodejs/property.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Top Reality plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=topreality-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Top Reality?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/topreality/property` **100**, `/v2/topreality/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=topreality-scraper) for plans.

### What data does the Top Reality API return?

Each endpoint returns structured JSON: **Top Reality Property** — `id`, `url`, `area`, `name`, `floor`, `image`; **Top Reality Search** — `results[]`, `results[].id`, `results[].url`, `results[].area`, `results[].name`, `results[].image`.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=topreality-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=topreality-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=topreality-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=topreality-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Top Reality is a trademark of its respective owner. This repository is not affiliated with or endorsed by Top Reality. Examples are released under the MIT license.</sub>
