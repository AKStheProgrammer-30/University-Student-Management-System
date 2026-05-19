from orchestrator.classifier import classify_intent
from agents.billing_agent import billing_agent
from agents.tech_agent import tech_agent
from agents.sales_agent import sales_agent

def route(message: str, history: list = []) -> dict:
    intent = classify_intent(message)
    
    if intent == "billing":
        response = billing_agent(message, history)
    elif intent == "technical":
        response = tech_agent(message, history)
    elif intent == "sales":
        response = sales_agent(message, history)
    else:
        response = billing_agent(message, history)
    
    # Check for handoff
    if response.startswith("HANDOFF:"):
        handoff_to = response.split(":")[1].strip().lower()
        
        if handoff_to == "technical":
            response = tech_agent(message, history)
            intent = "technical"
        elif handoff_to == "billing":
            response = billing_agent(message, history)
            intent = "billing"
        elif handoff_to == "sales":
            response = sales_agent(message, history)
            intent = "sales"
    
    return {
        "agent": intent,
        "response": response
    }