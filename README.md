# Inference Cost Calculator

**[Live demo](https://rohitrvd.github.io/inference-cost-calculator/)**

![Inference Cost Calculator: executive summary, reliability checks and break-even chart](docs/screenshot.png)

![Sensitivity chart: which levers move the self-hosted cost most](docs/screenshot-sensitivity.png)

Compare **Managed/Serverless API** vs **Self-Hosted GPU** inference cost from first principles. One HTML file, no build, no dependencies, no network calls, no tracking.

## Run it

- **Double-click `index.html`** (or `run.bat` on Windows, `./run.sh` on macOS/Linux).
- Or use the hosted copy: **[Live demo](https://rohitrvd.github.io/inference-cost-calculator/)**.

## What it does

- Sizes replicas from memory (weights + KV cache), prefill compute, decode bandwidth and TTFT/ITL targets, and names the bottleneck.
- Shows monthly/annual cost, blended $/1M tokens, cost per request, idle cost, and the break-even volume.
- Tornado chart and ranked levers; "missing high-impact inputs" questions.
- Scenario presets, JSON export/import of inputs, CSV export of results.
- Upload your own benchmark CSV (`model,gpu,concurrency,output_tokens_per_sec,ttft_ms,itl_ms[,input_tokens]`) to override the formula throughput.

## Read this before trusting a number

- **All GPU $/hour and API $/1M-token defaults are unverified placeholders.** Replace them with your quotes.
- GPU specs were entered from public datasheets on 2026-12-11; re-check them.
- Throughput is a first-order roofline estimate, not a benchmark. Add measured rows when you have them.
- Results are for comparing options and finding what matters, not for capacity commitments.

## Publish on GitHub Pages

1. Create a repo and push this folder to `main`.
2. Repo **Settings → Pages → Source: GitHub Actions**. The included workflow (`.github/workflows/pages.yml`) deploys `index.html` on every push.

## License

MIT, see [LICENSE](LICENSE).
