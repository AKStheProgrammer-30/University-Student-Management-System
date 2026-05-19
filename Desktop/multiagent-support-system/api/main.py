from fastapi import FastAPI
from api.schemas import ChatRequest, ChatResponse
from orchestrator.router import route
import uuid

app = FastAPI(
    title="Multi-Agent Customer Support System",
    description="AI-powered support system with billing, technical, and sales agents",
    version="1.0.0"
)

@app.get("/health")
def health():
    return {"status": "ok", "message": "Multi-Agent Support System is running"}

@app.post("/chat", response_model=ChatResponse)
def chat(request: ChatRequest):
    session_id = request.session_id or str(uuid.uuid4())
    
    result = route(message=request.message, history=[])
    
    return ChatResponse(
        session_id=session_id,
        agent=result["agent"],
        response=result["response"]
    )