class Message {
  role "user" | "assistant"
  content string
}

function Chat(messages: Message[]) -> string {
  client VercelGateway
  prompt #"
    {{ _.role("system") }}
    You are a helpful, friendly assistant. Answer questions clearly and concisely.

    {% for m in messages %}
    {{ _.role(m.role) }}
    {{ m.content }}
    {% endfor %}
  "#
}

test BasicChat {
  functions [Chat]
  args {
    messages [
      { role "user", content "What is BAML?" }
    ]
  }
}
