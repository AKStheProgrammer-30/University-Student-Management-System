from groq import Groq
from config.settings import GROQ_API_KEY, MODEL_NAME

client = Groq(api_key=GROQ_API_KEY)

TECH_SYSTEM_PROMPT = """You are a patient and knowledgeable technical support specialist.
You handle: login issues, app errors, bugs, account access, feature how-tos, and data problems.
Be clear, step-by-step, and solution focused. If the issue is not technical, say exactly: HANDOFF:billing or HANDOFF:sales depending on the topic.
Keep responses concise and helpful."""

def tech_agent(message: str, history: list = []) -> str:
    messages = [{"role": "system", "content": TECH_SYSTEM_PROMPT}]
    
    for h in history:
        messages.append(h)
    
    messages.append({"role": "user", "content": message})
    
    response = client.chat.completions.create(
        model=MODEL_NAME,
        messages=messages
    )
    
    return response.choices[0].message.content