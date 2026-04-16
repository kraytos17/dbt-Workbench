from __future__ import annotations

import base64
import logging
from typing import AsyncIterator

import httpx

from app.services.ai.provider_base import AiEvent, AiProvider, AiProviderRequest

logger = logging.getLogger(__name__)


class OpenCodeProvider(AiProvider):
    def __init__(
        self,
        api_key: str | None,
        base_url: str | None = None,
        username: str = "opencode",
        timeout_seconds: int = 120,
    ):
        self.api_key = api_key
        self.base_url = (base_url or "http://127.0.0.1:4096").rstrip("/")
        self.username = username
        self.timeout_seconds = timeout_seconds
        logger.info(
            f"OpenCodeProvider initialized: api_key_present={bool(api_key)}, "
            f"base_url={self.base_url}, username={self.username}"
        )

    def _auth_header(self) -> str:
        credentials = f"{self.username}:{self.api_key}"
        return "Basic " + base64.b64encode(credentials.encode()).decode()

    async def stream_chat(self, request: AiProviderRequest) -> AsyncIterator[AiEvent]:
        logger.info(
            f"OpenCode stream_chat called: api_key_present={bool(self.api_key)}, "
            f"base_url={self.base_url}, model={request.model_name}, "
            f"conversation_id={request.conversation_id}"
        )

        if not self.api_key:
            logger.warning("OpenCode api_key is None, returning fallback text")
            text = self._fallback_text(request.prompt)
            for chunk in self._chunk(text):
                yield AiEvent(event="token", data={"text": chunk})
            return

        headers = {
            "Authorization": self._auth_header(),
            "Content-Type": "application/json",
        }

        try:
            async with httpx.AsyncClient(timeout=self.timeout_seconds) as client:
                # Step 1: Create a session
                session_url = f"{self.base_url}/session"
                logger.info(f"Creating OpenCode session: POST {session_url}")
                session_resp = await client.post(
                    session_url,
                    headers=headers,
                    json={"title": f"dbt-wb-{request.conversation_id}"},
                )
                logger.info(
                    f"Session response: status={session_resp.status_code}, "
                    f"body={session_resp.text[:200]}"
                )
                session_resp.raise_for_status()
                session_id = session_resp.json()["id"]
                logger.info(f"Created OpenCode session: id={session_id}")

                # Step 2: Build parts - only use the prompt from request, not full history
                # OpenCode session/message API is different from standard chat APIs
                parts = []

                # Add system prompt as first part if present
                system_content = "You are dbt-Workbench AI Copilot. Provide concise, accurate guidance for dbt workflows."
                parts.append({"type": "text", "text": f"[System]: {system_content}"})

                # Add user prompt
                user_content = request.prompt or ""
                if request.messages:
                    # Get the last user message from history
                    for msg in reversed(request.messages):
                        if msg.get("role") == "user":
                            user_content = msg.get("content", "")
                            break

                parts.append({"type": "text", "text": f"[User]: {user_content}"})
                body: dict = {"parts": parts}
                # Don't send model field - let OpenCode use its default
                # if request.model_name:
                #     body["model"] = request.model_name

                # Step 3: Send message
                message_url = f"{self.base_url}/session/{session_id}/message"
                logger.info(
                    f"Sending OpenCode message: POST {message_url}, "
                    f"parts_count={len(parts)}, model={request.model_name}"
                )
                message_resp = await client.post(
                    message_url,
                    headers=headers,
                    json=body,
                )
                logger.info(
                    f"Message response: status={message_resp.status_code}, "
                    f"body_preview={message_resp.text[:500]}"
                )
                message_resp.raise_for_status()
                data = message_resp.json()

                logger.info(f"Full response JSON: {data}")

                # Step 4: Extract text from parts - handle both direct and nested formats
                # Response might be {"parts": [...]} or {"data": {"parts": [...]}}
                response_parts = data.get("parts", [])
                if not response_parts and data.get("data", {}).get("parts"):
                    response_parts = data["data"]["parts"]

                text = ""
                for part in response_parts:
                    if part.get("type") == "text":
                        text += part.get("text", "")

                if not text:
                    logger.warning("OpenCode returned no text in parts, using fallback")
                    text = self._fallback_text(request.prompt)
                else:
                    logger.info(
                        f"OpenCode response received: text_length={len(text)}, "
                        f"preview={text[:100]}"
                    )

        except httpx.HTTPStatusError as exc:
            logger.error(
                f"OpenCode HTTP error: status={exc.response.status_code}, "
                f"url={exc.request.url}, body={exc.response.text[:500]}"
            )
            text = self._fallback_text(request.prompt)
        except httpx.TimeoutException as exc:
            logger.error(
                f"OpenCode request timed out after {self.timeout_seconds}s: {exc}"
            )
            text = self._fallback_text(request.prompt)
        except Exception as exc:
            logger.error(f"OpenCode unexpected error: {type(exc).__name__}: {exc}")
            text = self._fallback_text(request.prompt)

        for chunk in self._chunk(text):
            yield AiEvent(event="token", data={"text": chunk})

    def _fallback_text(self, prompt: str) -> str:
        return (
            "OpenCode provider is not configured or unavailable. "
            "This is a local fallback response for prompt: "
            f"{prompt[:500]}"
        )

    def _chunk(self, text: str, size: int = 48):
        for i in range(0, len(text), size):
            yield text[i : i + size]
