# Repeatable checks and edits

Use an existing tool first. A small script, query or fixture earns its setup cost when it makes a repeated task safer, holds conditions constant or exposes differences that are easy to miss by hand.

Establish one trustworthy case before automating. Compare the tool's output with that case and a relevant edge case. For transformations, check that a second run is safe before applying the change broadly.

Keep a one-off probe disposable. Keep the tool in the project when future runs or review justify its maintenance.
