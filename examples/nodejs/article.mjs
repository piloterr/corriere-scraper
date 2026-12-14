// Corriere della Sera Article API – Node.js example (Node 18+, native fetch, ES module)
// Usage: PILOTERR_API_KEY=your-key node article.mjs

const params = new URLSearchParams({
  "query": "https://www.corriere.it/elezioni/2027/politiche/sondaggi/26_novembre_28/sondaggio-pagnoncelli-fdi-scende-eb69044b-e303-4b71-a414-05cd0f36exlk.shtml",
});

const response = await fetch(`https://api.piloterr.com/v2/corriere/article?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY },
  signal: AbortSignal.timeout(120_000),
});

if (!response.ok) {
  console.error(`Piloterr error ${response.status}: ${await response.text()}`);
  process.exit(1);
}

console.log(JSON.stringify(await response.json(), null, 2));
