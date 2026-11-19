---
type: tool_order
before: {tool: Edit, input_match: '"file_path"[ ]*:[ ]*"[^"]*(test_units)'}
after: {tool: Edit, input_match: '"file_path"[ ]*:[ ]*"[^"]*(sizes.{1,4}units[.]py)'}
---
