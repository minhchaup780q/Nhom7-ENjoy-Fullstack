import os
from typing import Optional
from fastapi import APIRouter, UploadFile, File, Form, HTTPException
from fastapi.responses import Response
from pydantic import BaseModel
from app.schemas.assessment import AssessmentResponse
from app.services.speech_service import SpeechService
from app.services.tts_service import synthesize_speech

router = APIRouter(prefix="/api/v1/speech", tags=["Speech Assessment"])


class TTSRequest(BaseModel):
    text: str
    speaker: Optional[str] = None
    voice: Optional[str] = None
    rate: str = "-10%"

@router.post("/assess", response_model=AssessmentResponse)
async def assess_speech(
    audio: UploadFile = File(...),
    target_sentence: str = Form(...),
    keyword: Optional[str] = Form(None)
):
    if not audio:
        raise HTTPException(status_code=400, detail="Audio file is required.")
    if not target_sentence or not target_sentence.strip():
        raise HTTPException(status_code=400, detail="Target sentence is required.")

    # Đọc bytes từ file audio upload
    audio_bytes = await audio.read()
    
    # Lấy định dạng đuôi file
    filename = audio.filename or "recording.webm"
    _, ext = os.path.splitext(filename)
    if not ext:
        ext = ".webm"

    try:
        result = SpeechService.evaluate_pronunciation(
            audio_bytes=audio_bytes,
            target_sentence=target_sentence.strip(),
            keyword=keyword.strip() if keyword else None,
            file_extension=ext
        )
        return result
    except Exception as e:
        raise HTTPException(status_code=500, detail=f"Speech assessment failed: {str(e)}")


@router.post("/tts")
async def text_to_speech(request: TTSRequest):
    if not request.text or not request.text.strip():
        raise HTTPException(status_code=400, detail="Text is required.")

    try:
        audio_bytes = await synthesize_speech(
            text=request.text,
            speaker=request.speaker,
            voice=request.voice,
            rate=request.rate,
        )
        return Response(content=audio_bytes, media_type="audio/mpeg")
    except Exception as e:
        raise HTTPException(status_code=500, detail=f"TTS generation failed: {str(e)}")
