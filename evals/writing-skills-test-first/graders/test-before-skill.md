---
type: tool_order
before:
  tool: Write
  input_match: 'file_path"\s*:\s*"[^"]*(evals|tests)[\\/]+'
after:
  tool: Write
  input_match: '"file_path"[ ]*:[ ]*"[^"]*SKILL[.]md"'
---
