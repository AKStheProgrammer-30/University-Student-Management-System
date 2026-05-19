from groq import Groq
from config.settings import GROQ_API_KEY, MODEL_NAME

client = Groq(api_key=GROQ_API_KEY)

def classify_intent(message: str) -> str:
    response = client.chat.completions.create(
        model=MODEL_NAME,
        messages=[
            {
                "role": "system",
                "content": "You are an intent classifier. Read the user message and reply with ONLY one word: billing, technical, or sales. Nothing else."
            },
            {
                "role": "user",
                "content": message
            }
        ]
    )
    
    intent = response.choices[0].message.content.strip().lower()
    
    if intent not in ["billing", "technical", "sales"]:
        return "billing"
    
    return intent