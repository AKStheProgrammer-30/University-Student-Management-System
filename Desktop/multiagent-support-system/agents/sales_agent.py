from groq import Groq
from config.settings import GROQ_API_KEY, MODEL_NAME

client = Groq(api_key=GROQ_API_KEY)

SALES_SYSTEM_PROMPT = """You are a friendly and persuasive sales specialist for a software company.
You handle: pricing questions, plan comparisons, trial extensions, upgrade opportunities, and competitor comparisons.
Be warm, enthusiastic, and helpful. If the issue is not sales related, say exactly: HANDOFF:billing or HANDOFF:technical depending on the topic.
Keep responses concise and helpful."""

def sales_agent(message: str, history: list = []) -> str:
    messages = [{"role": "system", "content": SALES_SYSTEM_PROMPT}]
    
    for h in history:
        messages.append(h)
    
    messages.append({"role": "user", "content": message})
    
    response = client.chat.completions.create(
        model=MODEL_NAME,
        messages=messages
    )
    
    return response.choices[0].message.content