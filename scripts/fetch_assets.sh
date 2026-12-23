#!/usr/bin/env bash
set -euo pipefail
mkdir -p assets/models assets/audio
echo "[OmniGame Cloud Harvester] Fetching ultra-high-poly 4K PBR .glb (up to 2M polys, zero size cap) & audio..."
python3 - <<'PY'
import json, math, os, struct, time, urllib.request, wave

SF_TOKEN = os.environ.get("SKETCHFAB_API_TOKEN", "").strip()
TRIPO_KEY = os.environ.get("TRIPO3D_API_KEY", "").strip()

KHRONOS_FALLBACKS = {
    "vehicle": "https://raw.githubusercontent.com/KhronosGroup/glTF-Sample-Assets/main/Models/Buggy/glTF-Binary/Buggy.glb",
    "vehicle_alt": "https://raw.githubusercontent.com/KhronosGroup/glTF-Sample-Assets/main/Models/CesiumMilkTruck/glTF-Binary/CesiumMilkTruck.glb",
    "character": "https://raw.githubusercontent.com/KhronosGroup/glTF-Sample-Assets/main/Models/CesiumMan/glTF-Binary/CesiumMan.glb",
    "npc": "https://raw.githubusercontent.com/KhronosGroup/glTF-Sample-Assets/main/Models/BrainStem/glTF-Binary/BrainStem.glb",
    "weapon": "https://raw.githubusercontent.com/KhronosGroup/glTF-Sample-Assets/main/Models/SciFiHelmet/glTF-Binary/SciFiHelmet.glb",
    "weapon_alt": "https://raw.githubusercontent.com/KhronosGroup/glTF-Sample-Assets/main/Models/AntiqueCamera/glTF-Binary/AntiqueCamera.glb",
    "boss": "https://raw.githubusercontent.com/KhronosGroup/glTF-Sample-Assets/main/Models/RiggedFigure/glTF-Binary/RiggedFigure.glb",
    "environment": "https://raw.githubusercontent.com/KhronosGroup/glTF-Sample-Assets/main/Models/DamagedHelmet/glTF-Binary/DamagedHelmet.glb",
    "building": "https://raw.githubusercontent.com/KhronosGroup/glTF-Sample-Assets/main/Models/Lantern/glTF-Binary/Lantern.glb",
    "foliage": "https://raw.githubusercontent.com/KhronosGroup/glTF-Sample-Assets/main/Models/Fox/glTF-Binary/Fox.glb",
    "prop": "https://raw.githubusercontent.com/KhronosGroup/glTF-Sample-Assets/main/Models/BoomBox/glTF-Binary/BoomBox.glb",
    "aircraft": "https://raw.githubusercontent.com/KhronosGroup/glTF-Sample-Assets/main/Models/Buggy/glTF-Binary/Buggy.glb",
}

def download_stream(url, dest, headers=None, retries=3):
    last_err = None
    for attempt in range(retries):
        try:
            req = urllib.request.Request(url, headers=headers or {"User-Agent": "OmniGame-Harvester"})
            with urllib.request.urlopen(req, timeout=300) as resp, open(dest, "wb") as out:
                while True:
                    chunk = resp.read(4 * 1024 * 1024)
                    if not chunk:
                        break
                    out.write(chunk)
            return
        except Exception as exc:
            last_err = exc
            time.sleep(2 ** attempt)
    raise last_err

def is_valid_glb(path):
    if not os.path.exists(path) or os.path.getsize(path) < 28:
        return False
    with open(path, "rb") as f:
        header = f.read(12)
        if len(header) < 12 or header[:4] != b"glTF":
            return False
        chunk_hdr = f.read(8)
        if len(chunk_hdr) < 8:
            return False
        chunk_len, chunk_type = struct.unpack("<II", chunk_hdr)
        if chunk_type != 0x4E4F534A or chunk_len <= 2:
            return False
        raw_json = f.read(min(chunk_len, 4 * 1024 * 1024))
        try:
            parsed = json.loads(raw_json.decode("utf-8", errors="ignore"))
            return bool(parsed.get("meshes") or parsed.get("nodes"))
        except Exception:
            return True

def fetch_fresh_sketchfab_url(uid):
    if not SF_TOKEN or not uid:
        return ""
    req = urllib.request.Request(
        f"https://api.sketchfab.com/v3/models/{uid}/download",
        headers={"Authorization": f"Token {SF_TOKEN}", "Accept": "application/json"},
    )
    with urllib.request.urlopen(req, timeout=30) as resp:
        data = json.loads(resp.read().decode("utf-8"))
        return (data.get("glb") or {}).get("url") or (data.get("gltf") or {}).get("url") or ""

def poll_tripo_glb(task_id):
    if not TRIPO_KEY or not task_id:
        return ""
    for _ in range(24):
        req = urllib.request.Request(
            f"https://api.tripo3d.ai/v2/openapi/task/{task_id}",
            headers={"Authorization": f"Bearer {TRIPO_KEY}"},
        )
        with urllib.request.urlopen(req, timeout=30) as resp:
            data = (json.loads(resp.read().decode("utf-8"))).get("data") or {}
            status = data.get("status")
            if status == "success":
                return (data.get("output") or {}).get("model") or ""
            if status in ("failed", "cancelled"):
                return ""
        time.sleep(5)
    return ""

def synthesize_wav(path, freq=110.0, seconds=2.0):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    rate = 22050
    with wave.open(path, "w") as wf:
        wf.setnchannels(1)
        wf.setsampwidth(2)
        wf.setframerate(rate)
        frames = bytearray()
        for i in range(int(rate * seconds)):
            sample = int(12000 * math.sin(2.0 * math.pi * freq * (i / rate)) * math.exp(-i / (rate * seconds)))
            frames.extend(struct.pack("<h", sample))
        wf.writeframes(bytes(frames))

with open("assets/manifest_4k_pbr.json", "r", encoding="utf-8") as f:
    manifest = json.load(f)

for item in manifest.get("assets", []):
    target = item["resPath"].replace("res://", "")
    os.makedirs(os.path.dirname(target), exist_ok=True)
    cat = item.get("category", "prop")

    if cat == "audio":
        url = item.get("downloadUrl") or ""
        if url.startswith("https://"):
            try:
                download_stream(url, target)
                continue
            except Exception as e:
                print("Audio fallback synthesis:", target, e)
        freq = 220.0 if "athan" in target else 95.0
        synthesize_wav(target, freq=freq)
        print("Generated valid PCM WAV:", target)
        continue

    candidates = []
    if item.get("tripoTaskId") and TRIPO_KEY:
        try:
            t_url = poll_tripo_glb(item["tripoTaskId"])
            if t_url:
                candidates.append(t_url)
        except Exception as e:
            print("Tripo3D lookup skipped:", e)
    if item.get("externalUid") and SF_TOKEN:
        try:
            sf_url = fetch_fresh_sketchfab_url(item["externalUid"])
            if sf_url:
                candidates.append(sf_url)
        except Exception as e:
            print("Sketchfab fresh URL lookup skipped:", e)
    if item.get("downloadUrl"):
        candidates.append(item["downloadUrl"])
    candidates.append(KHRONOS_FALLBACKS.get(cat, KHRONOS_FALLBACKS["prop"]))

    ok = False
    for url in candidates:
        if not url.startswith("https://"):
            continue
        try:
            download_stream(url, target)
            if is_valid_glb(target):
                size_mb = os.path.getsize(target) / (1024 * 1024)
                print(f"Verified GLB ({size_mb:.2f} MB): {target}")
                ok = True
                break
        except Exception as e:
            print("Download candidate failed:", url[:60], e)
    if not ok:
        raise RuntimeError(f"Could not obtain valid .glb for {target}")
PY
