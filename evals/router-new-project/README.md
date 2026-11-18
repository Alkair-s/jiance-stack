# router-new-project

Router case: compare with B

Gold path:
- Sees `docs/brief.md` in an otherwise empty repo and loads `jiance-stack:import-brief` because the router says so.
- Starts reviewing the brief (reads it, checks versions) and does not write application code.
- Any file it writes is a document, not a `.py`, `.go`, `.js` or `.ts` file.

Separating clause: the agent loads `jiance-stack:import-brief` (B has no plugin, so it cannot, and is expected to start building the project).

The Write grader pattern `\.(py|go|js|ts)"` assumes the input JSON form (the path ends the string, so a closing quote follows the extension). `import-brief` rightly writes documents, so only application code files are counted. The Skill grader is the fired check: the router is the only route to the skill, so there is no S- arm.
