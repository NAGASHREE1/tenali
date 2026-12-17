#!/usr/bin/env python3
"""Trim leading and trailing near-silence from 16-bit PCM WAV files, in place.

Used by scripts/generate-audio.sh so spoken number words land right on the beat.
Only the Python standard library is required.
"""

import struct
import sys
import wave

THRESHOLD = 260  # roughly -42 dBFS
PAD_MS = 28


def trim(path: str) -> None:
    with wave.open(path, "rb") as wav:
        params = wav.getparams()
        raw = wav.readframes(wav.getnframes())

    if params.sampwidth != 2 or params.nchannels < 1:
        return

    channels = params.nchannels
    count = len(raw) // 2
    flat = struct.unpack("<" + "h" * count, raw)
    frames = [flat[i : i + channels] for i in range(0, count, channels)]
    if not frames:
        return

    start = 0
    while start < len(frames) and max(abs(v) for v in frames[start]) < THRESHOLD:
        start += 1
    end = len(frames)
    while end > start and max(abs(v) for v in frames[end - 1]) < THRESHOLD:
        end -= 1
    if start >= end:
        return

    pad = int(params.framerate * PAD_MS / 1000)
    start = max(0, start - pad)
    end = min(len(frames), end + pad)

    out = b"".join(struct.pack("<" + "h" * channels, *frame) for frame in frames[start:end])
    with wave.open(path, "wb") as wav:
        wav.setnchannels(channels)
        wav.setsampwidth(params.sampwidth)
        wav.setframerate(params.framerate)
        wav.writeframes(out)


if __name__ == "__main__":
    for file_path in sys.argv[1:]:
        trim(file_path)
