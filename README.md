<p align="center">
  <a href="https://www.piloterr.com"><img src="images/banner.png" alt="Sreality Scraper API by Piloterr – scrape Sreality data as JSON" width="100%"></a>
</p>

# Sreality Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Sreality Scraper API** lets you extract public data from Sreality as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Sreality Property API** — Read one Sreality property, including its price, location, area, description, and seller.
- **Sreality Search API** — List Sreality properties for a keyword or a search URL, with price, location, layout, and area.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Sreality Property API](#sreality-property-api) | `/v2/sreality/property` | 100 | Read one Sreality property, including its price, location, area, description, and seller. |
| [Sreality Search API](#sreality-search-api) | `/v2/sreality/search` | 100 | List Sreality properties for a keyword or a search URL, with price, location, layout, and area. |

## Table of contents

- [How it works](#how-it-works)
- [Sreality Property API](#sreality-property-api)
- [Sreality Search API](#sreality-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Sreality Property API

Read one Sreality property, including its price, location, area, description, and seller.

`GET | POST https://api.piloterr.com/v2/sreality/property` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Property URL under /detail/. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/sreality/property",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.sreality.cz/detail/prodej/byt/1+kk/karvina-karvina-tr-17-listopadu/85155916",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type SrealityProperty = {
  id?: string;
  url?: string;
  area?: number;
  name?: string;
  floor?: number;
  image?: string;
  price?: number;
  views?: number;
  floors?: number;
  images?: string[];
  layout?: string;
  category?: string;
  latitude?: number;
  location?: string;
  condition?: string;
  longitude?: number;
  ownership?: string;
  posted_at?: string;
  reference?: string;
  attributes?: {
    name?: string;
    value?: string;
  }[];
  offer_type?: string;
  updated_at?: string;
  agency_name?: string;
  description?: string;
  seller_name?: string;
  [key: string]: unknown;
};

const params = new URLSearchParams({
  "query": "https://www.sreality.cz/detail/prodej/byt/1+kk/karvina-karvina-tr-17-listopadu/85155916",
});

const response = await fetch(`https://api.piloterr.com/v2/sreality/property?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as SrealityProperty;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/sreality/property
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.sreality.cz/detail/prodej/byt/1+kk/karvina-karvina-tr-17-listopadu/85155916"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "85155916",
  "url": "https://www.sreality.cz/detail/prodej/byt/1+kk/karvina-karvina-tr-17-listopadu/85155916",
  "area": 32,
  "name": "Prodej bytu 1+kk 32 m²",
  "floor": 12,
  "image": "https://d18-a.sdn.cz/d_18/c_img_qI_B/kPWfy1wi0LCohZ6K3DImuvBW/929d.jpeg",
  "price": 1549000,
  "views": 1558,
  "floors": 14,
  "images": [
    "https://d18-a.sdn.cz/d_18/c_img_qI_B/kPWfy1wi0LCohZ6K3DImuvBW/929d.jpeg",
    "https://d18-a.sdn.cz/d_18/c_img_qI_B/nZuUdRfNJBQMqjKocImuvCC/5899.jpeg"
  ],
  "layout": "1+kk",
  "category": "Byty",
  "latitude": 49.8562486608442,
  "location": "tř. 17. listopadu, Karviná",
  "condition": "Velmi dobrý",
  "longitude": 18.5382685974072,
  "ownership": "Družstevní",
  "posted_at": "2026-12-04",
  "reference": "962875",
  "attributes": [
    {
      "name": "Výtah",
      "value": "Ano"
    },
    {
      "name": "Vybavení",
      "value": "Ne"
    }
  ],
  "offer_type": "Prodej",
  "updated_at": "2026-12-18",
  "agency_name": "M&M Reality",
  "description": "Hledáte útulné bydlení nebo byt k investici? Pojďme se spolu na něj podívat. Nabízím k prodeji dr. byt o dispozici 1+kk o výměře 32m2, na…",
  "seller_name": "example"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string |  |
| `url` | string |  |
| `area` | integer |  |
| `name` | string |  |
| `floor` | integer |  |
| `image` | string |  |
| `price` | integer |  |
| `views` | integer |  |
| `floors` | integer |  |
| `images` | string[] |  |
| `layout` | string |  |
| `category` | string |  |
| `latitude` | number |  |
| `location` | string |  |
| `condition` | string |  |
| `longitude` | number |  |
| `ownership` | string |  |
| `posted_at` | string |  |
| `reference` | string |  |
| `attributes[]` | object[] |  |
| `attributes[].name` | string |  |
| `attributes[].value` | string |  |
| `offer_type` | string |  |
| `updated_at` | string |  |
| `agency_name` | string |  |

## Sreality Search API

List Sreality properties for a keyword or a search URL, with price, location, layout, and area.

`GET | POST https://api.piloterr.com/v2/sreality/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword or an Sreality search URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/sreality/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "byt",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type SrealitySearch = {
  results?: {
    id?: string;
    url?: string;
    area?: number;
    name?: string;
    image?: string;
    price?: number;
    layout?: string;
    category?: string;
    location?: string;
    offer_type?: string;
    price_display?: string;
    price_per_sqm?: number;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "byt",
});

const response = await fetch(`https://api.piloterr.com/v2/sreality/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as SrealitySearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/sreality/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "byt"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "85155916",
      "url": "https://www.sreality.cz/detail/prodej/byt/1+kk/karvina-karvina-tr-17-listopadu/85155916",
      "area": 32,
      "name": "Prodej bytu 1+kk 32 m²",
      "image": "https://d18-a.sdn.cz/d_18/c_img_qI_B/kPWfy1wi0LCohZ6K3DImuvBW/929d.jpeg",
      "price": 1549000,
      "layout": "1+kk",
      "category": "Byty",
      "location": "tř. 17. listopadu, Karviná",
      "offer_type": "Prodej",
      "price_display": "1 549 000 Kč",
      "price_per_sqm": 48406
    }
  ],
  "pagination": {
    "next": "https://www.sreality.cz/hledani/prodej/byty?strana=2",
    "page": 1,
    "per_page": 22,
    "total_pages": 1022,
    "total_results": 22469
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].area` | integer |  |
| `results[].name` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].layout` | string |  |
| `results[].category` | string |  |
| `results[].location` | string |  |
| `results[].offer_type` | string |  |
| `results[].price_display` | string |  |
| `results[].price_per_sqm` | integer |  |
| `pagination` | object |  |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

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
- **One API key, hundreds of sources** — Sreality plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Sreality?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/sreality/property` **100**, `/v2/sreality/search` **100**. See the [Piloterr website](https://www.piloterr.com) for plans.

### What data does the Sreality API return?

Each endpoint returns structured JSON: **Sreality Property** — `id`, `url`, `area`, `name`, `floor`, `image`; **Sreality Search** — `results[]`, `results[].id`, `results[].url`, `results[].area`, `results[].name`, `results[].image`.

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

- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Automobile.tn Scraper API](https://github.com/piloterr/automobiletn-scraper)
- [Autoplius Scraper API](https://github.com/piloterr/autoplius-scraper)
- [AutoScout24 Scraper API](https://github.com/piloterr/autoscout24-scraper)
- [Autotalli Scraper API](https://github.com/piloterr/autotalli-scraper)
- [Autotrader Scraper API](https://github.com/piloterr/autotrader-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library).
- 🔑 [Get your API key](https://app.piloterr.com).

---

<p align="center">
  <a href="https://www.piloterr.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Sreality is a trademark of its respective owner. This repository is not affiliated with or endorsed by Sreality. Examples are released under the MIT license.</sub>
