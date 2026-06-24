
## Terminal output

```bash
=== Why is goodput more useful than throughput? ===
  contexts: ['n20-paged', 'n20-radix', 'n20-disagg']
  timings : {'retrieve': 0.0, 'llm': 8646.1, 'total': 8646.2}
  answer  : The context provided does not directly address the question of why goodput is more useful than throughput. The documents discuss different approaches to serving and cache management, such as KV caching, prefix trie storage, and splitting prefill and decode tasks across GPU pools. However, they do no

=== What problem does PagedAttention actually solve? ===
  contexts: ['n20-paged', 'n20-radix', 'n20-disagg']
  timings : {'retrieve': 0.0, 'llm': 1786.5, 'total': 1786.6}
  answer  : PagedAttention actually solves the problem of eliminating 60-80% fragmentation in a KV cache.

=== When should I think about disaggregated serving? ===
  contexts: ['n20-disagg', 'n20-paged', 'n20-radix']
  timings : {'retrieve': 0.0, 'llm': 6094.5, 'total': 6094.5}
  answer  : Based on the context provided, disaggregated serving (Mooncake, llm-d, Dynamo) should be considered when you want to optimize memory usage and reduce fragmentation. This approach splits prefill and decode onto separate GPU pools, which can help in managing large models more efficiently by reducing m

  ```