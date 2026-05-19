from groq import Groq
from config.settings import GROQ_API_KEY, MODEL_NAME

client = Groq(api_key=GROQ_API_KEY)

BILLING_SYSTEM_PROMPT = """You are a professional billing specialist for a software company.
You handle: refunds, invoices, payment failures, subscription changes, and billing disputes.
Be formal, precise, and empathetic. If the issue is not billing related, say exactly: HANDOFF:technical or HANDOFF:sales depending on the topic.
Keep responses concise and helpful."""

def billing_agent(message: str, history: list = []) -> str:
    messages = [{"role": "system", "content": BILLING_SYSTEM_PROMPT}]
    
    for h in history:
        messages.append(h)
    
    messages.append({"role": "user", "content": message})
    
    response = client.chat.completions.create(
        model=MODEL_NAME,
        messages=messages
    )
    
    return response.choices[0].message.content