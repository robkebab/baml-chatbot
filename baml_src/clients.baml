// Vercel AI Gateway client
// See: https://docs.boundaryml.com/ref/llm-client-providers/vercel-ai-gateway
client<llm> VercelGateway {
  provider openai-generic
  options {
    base_url "https://ai-gateway.vercel.sh/v1"
    api_key env.VERCEL_AI_GATEWAY_TOKEN
    model "anthropic/claude-sonnet-4-20250514"
  }
}

// Retry policy for resilience
retry_policy Exponential {
  max_retries 2
  strategy {
    type exponential_backoff
    delay_ms 300
    multiplier 1.5
    max_delay_ms 10000
  }
}
