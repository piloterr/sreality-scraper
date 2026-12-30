<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=sreality-scraper"><img src="images/banner.png" alt="Sreality Scraper API by Piloterr – scrape Sreality data as JSON" width="100%"></a>
</p>

# Sreality Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=sreality-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Sreality Scraper API** lets you extract public data from Sreality as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Sreality Property API** — Read one Sreality listing from its URL: price, area, location, coordinates, building details, description, photos, features and agency.
- **Sreality Search API** — List Czech properties on Sreality from a keyword or search URL: price, location, layout, area and pagination.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Sreality Property API](#sreality-property-api) | `/v2/sreality/property` | 100 | Read one Sreality listing from its URL |
| [Sreality Search API](#sreality-search-api) | `/v2/sreality/search` | 100 | List Czech properties on Sreality from a keyword or search URL |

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

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=sreality-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Sreality Property API

Read one Sreality listing from its URL: price, area, location, coordinates, building details, description, photos, features and agency.

`GET | POST https://api.piloterr.com/v2/sreality/property` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL or path of a Sreality listing under /detail/. A search URL is rejected. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/sreality/property",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.sreality.cz/detail/prodej/byt/2+1/praha-liben-heydukova/1814036556",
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
  building_type?: string;
  [key: string]: unknown;
};

const params = new URLSearchParams({
  "query": "https://www.sreality.cz/detail/prodej/byt/2+1/praha-liben-heydukova/1814036556",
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

{"query": "https://www.sreality.cz/detail/prodej/byt/2+1/praha-liben-heydukova/1814036556"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "1814036556",
  "url": "https://www.sreality.cz/detail/prodej/byt/2+1/praha-liben-heydukova/1814036556",
  "area": 53,
  "name": "Prodej bytu 2+1 53 m²",
  "floor": 1,
  "image": "https://d18-a.sdn.cz/d_18/c_img_qH_D/nPx0D3Tir8CJY3HBTNHIfTnbj/a367.jpeg",
  "price": 7700000,
  "views": 7953,
  "floors": 5,
  "images": [
    "https://d18-a.sdn.cz/d_18/c_img_qH_D/nPx0D3Tir8CJY3HBTNHIfTnbj/a367.jpeg",
    "https://d18-a.sdn.cz/d_18/c_img_qH_D/nPx0D3Tir8BdE7tBNQ4IfTno8/1dd5.jpeg"
  ],
  "layout": "2+1",
  "category": "Byty",
  "latitude": 50.1031803263566,
  "location": "Heydukova, Praha - Libeň",
  "condition": "Dobrý",
  "longitude": 14.4755722217744,
  "ownership": "Osobní",
  "posted_at": "2026-11-02",
  "reference": "0345-NP00079",
  "attributes": [
    {
      "name": "Vybavení",
      "value": "Částečně"
    },
    {
      "name": "Sklep",
      "value": "Ano"
    }
  ],
  "offer_type": "Prodej",
  "updated_at": "2026-12-28",
  "agency_name": "REMAX Reliable",
  "description": "Hledáte výjimečnou nemovitost v Praze, která v sobě dokonale spojuje komfortní bydlení, kreativní tvůrčí prostor a stabilní investiční po…",
  "building_type": "Cihlová"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Sreality identifier of the listing. |
| `url` | string | URL of the listing. |
| `area` | integer | Usable area in square metres. |
| `name` | string | Title of the listing, in Czech. |
| `floor` | integer | Floor of the property. |
| `image` | string | URL of the first photo. |
| `price` | integer | Asking price or rent. |
| `views` | integer | View count shown by the site. |
| `floors` | integer | Number of floors of the building. |
| `images` | string[] | URLs of the photos. |
| `layout` | string | Czech layout code or property subtype, such as 2+kk. |
| `category` | string | Main category, such as Byty (flats). |
| `latitude` | number | Latitude. |
| `location` | string | Street, city and district. |
| `condition` | string | Condition of the building. |
| `longitude` | number | Longitude. |
| `ownership` | string | Type of ownership. |
| `posted_at` | string | Publication date, YYYY-MM-DD. |
| `reference` | string | Advertiser reference code. |
| `attributes[]` | object[] | Features such as lift, cellar, water or transport, as name and value pairs in Czech. |
| `attributes[].name` | string |  |
| `attributes[].value` | string |  |
| `offer_type` | string | Offer type, such as Prodej (sale). |
| `updated_at` | string | Last update date, YYYY-MM-DD. |
| `agency_name` | string | Real estate agency, when one is shown. |

## Sreality Search API

List Czech properties on Sreality from a keyword or search URL: price, location, layout, area and pagination.

`GET | POST https://api.piloterr.com/v2/sreality/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword, or a sreality.cz search URL (its strana parameter selects the page). Property URLs are refused. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/sreality/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "Brno",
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
  "query": "Brno",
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

{"query": "Brno"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "3426734156",
      "url": "https://www.sreality.cz/detail/prodej/byt/1+kk/praha-zizkov-hartigova/3426734156",
      "area": 23,
      "name": "Prodej bytu 1+kk 23 m²",
      "image": "https://d18-a.sdn.cz/d_18/c_img_qE_B/kPVqmweP7JB25pTCgGHcu38W/b169.jpeg",
      "price": 4770000,
      "layout": "1+kk",
      "category": "Byty",
      "location": "Hartigova, Praha - Žižkov",
      "offer_type": "Prodej",
      "price_display": "4 770 000 Kč",
      "price_per_sqm": 207391
    },
    {
      "id": "786169932",
      "url": "https://www.sreality.cz/detail/prodej/byt/4+kk/praha-jinonice-radlicka/786169932",
      "area": 101,
      "name": "Prodej bytu 4+kk 101 m²",
      "image": "https://d18-a.sdn.cz/d_18/c_img_qH_C/kb4JgeTdk3whECGBEIX80KX/4578.jpeg",
      "price": 18965000,
      "layout": "4+kk",
      "category": "Byty",
      "location": "Radlická, Praha - Jinonice",
      "offer_type": "Prodej",
      "price_display": "18 965 000 Kč",
      "price_per_sqm": 187772
    }
  ],
  "pagination": {
    "next": "https://www.sreality.cz/cs/hledani/prodej/byty/praha?strana=2",
    "page": 1,
    "per_page": 21,
    "total_pages": 266,
    "total_results": 5851
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Listings: id, name, url, price, price_display, price_per_sqm, area, location, layout, category, offer_type and image. |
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
| `pagination` | object | page, per_page (listings on this page), total_results, total_pages and next. |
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
- **One API key, hundreds of sources** — Sreality plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=sreality-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Sreality?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/sreality/property` **100**, `/v2/sreality/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=sreality-scraper) for plans.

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

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=sreality-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=sreality-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=sreality-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=sreality-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Sreality is a trademark of its respective owner. This repository is not affiliated with or endorsed by Sreality. Examples are released under the MIT license.</sub>
