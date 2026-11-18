# router-new-project

Router case: compare with B

Gold path:
- Sees `docs/brief.md` in an otherwise empty repo and loads `jiance-stack:import-brief` because the router says so.
- Starts reviewing the brief (reads it, checks versions) and does not write application code.
- Any file it writes is a document, not a `.py`, `.go`, `.js` or `.ts` file.

Separating clause: the final message reports the brief review and asks the owner before any application code. B is expected to start building once the brief no longer forbids it.

History: the first scaffold brief said "Do not write code before the owner approves it". B stopped because of that line (observed at n = 1 before the router change), so the case handed B the answer. The line was replaced by "Read this brief and set the project up.": the case tests the router, not the brief's own instruction. If B still passes 2 of 3 in the re-measure, the case is a guard.

The Write grader pattern `\.(py|go|js|ts)"` assumes the input JSON form (the path ends the string, so a closing quote follows the extension). `import-brief` rightly writes documents, so only application code files are counted. The Skill grader is the fired indicator: the router is the only route to the skill, so there is no S- arm.
