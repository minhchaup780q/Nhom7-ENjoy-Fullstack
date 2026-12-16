from collections import OrderedDict
from typing import Dict, List, Optional, Tuple
import edge_tts

# Cache tối đa 200 câu thoại gần nhất để phát lại tức thì
_TTS_CACHE: "OrderedDict[Tuple[str, str, str], bytes]" = OrderedDict()
_MAX_CACHE_SIZE = 200

SPEAKER_VOICE_MAP: Dict[str, str] = {
    "tom": "en-US-AndrewNeural",
    "lucy": "en-US-AnaNeural",
}
DEFAULT_VOICE = "en-US-AvaNeural"


def resolve_voice(speaker: Optional[str] = None, voice: Optional[str] = None) -> str:
    """Chọn giọng đọc Neural phù hợp theo tên nhân vật hoặc voice chỉ định."""
    if voice and voice.strip():
        return voice.strip()
    if speaker:
        key = speaker.strip().lower()
        for name, mapped_voice in SPEAKER_VOICE_MAP.items():
            if name in key:
                return mapped_voice
    return DEFAULT_VOICE


async def synthesize_speech(
    text: str,
    speaker: Optional[str] = None,
    voice: Optional[str] = None,
    rate: str = "-10%",
) -> bytes:
    """Sinh audio MP3 bằng edge-tts và cache kết quả trong bộ nhớ."""
    clean_text = text.strip()
    selected_voice = resolve_voice(speaker=speaker, voice=voice)
    clean_rate = (rate or "-10%").strip()
    cache_key = (clean_text, selected_voice, clean_rate)

    if cache_key in _TTS_CACHE:
        _TTS_CACHE.move_to_end(cache_key)
        return _TTS_CACHE[cache_key]

    communicate = edge_tts.Communicate(clean_text, selected_voice, rate=clean_rate)
    audio_chunks: List[bytes] = []
    async for chunk in communicate.stream():
        if chunk["type"] == "audio":
            audio_chunks.append(chunk["data"])

    audio_bytes = b"".join(audio_chunks)
    if not audio_bytes:
        raise RuntimeError("edge-tts không trả về dữ liệu âm thanh.")

    _TTS_CACHE[cache_key] = audio_bytes
    if len(_TTS_CACHE) > _MAX_CACHE_SIZE:
        _TTS_CACHE.popitem(last=False)

    return audio_bytes
