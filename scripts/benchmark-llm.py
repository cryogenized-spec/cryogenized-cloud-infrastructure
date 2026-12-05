#!/usr/bin/env python3
import json
import urllib.request

payload = {
    "model": "hermes3:8b",
    "prompt": "Write a short dialogue between a librarian and a traveler seeking a mysterious book. Maintain their distinct voices.",
    "stream": False,
    "options": {"num_ctx": 4096, "num_predict": 120, "num_thread": 2},
}
req = urllib.request.Request("http://127.0.0.1:11434/api/generate",
    data=json.dumps(payload).encode(), headers={"Content-Type": "application/json"})
with urllib.request.urlopen(req, timeout=600) as response:
    result = json.load(response)
seconds = result.get("eval_duration", 0) / 1e9
print(json.dumps({"response": result.get("response"),
    "tokens": result.get("eval_count"),
    "generation_seconds": seconds,
    "tokens_per_second": result.get("eval_count", 0) / seconds if seconds else None,
    "load_seconds": result.get("load_duration", 0) / 1e9,
    "total_seconds": result.get("total_duration", 0) / 1e9}, indent=2))
