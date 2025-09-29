import from byllm { Model }


# Force Gemini model, using GEMINI_API_KEY from environment
 glob llm =
    Model( model_name="gemini/gemini-2.5-flash",verbose= True);


def ask_ai(question: str) -> str by llm();


with entry {
    result = ask_ai("Who was Albert Einstein?");
    print(result);
}
