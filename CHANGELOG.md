# Changes

## 0.3.2

Undo, keys and the draft:

- Undo and Redo work on a canvas with a table. The canvas reports how high it drew the table, and each report became a step of its own: Undo was offered for a form nobody had changed, never came to an end, and Redo was gone after one step.
- Ctrl+Z, Ctrl+Y and Ctrl+D work after a dialog was closed with its button. Only Escape brought them back.
- What was typed right before a dialog closed or the tab changed is in the draft of the browser. It was lost when the page was reloaded then.

Numbers and lists:

- The number fields show and take two decimals. A size of 8.5 pt was shown as 9, and 21.75 mm became 21.
- `a5`, `landscape`, `qr`, `rows` or a lower-case alignment in an imported form are shown as what they are. The lists fell back to their first entry and wrote that into the form, so a border or an alignment was lost by selecting the element.
- `Insert as` keeps `an amount` and `a quantity` when the tab `Fields` is opened. It went back to `the value`.

Blocks and tables:

- A new, copied or pasted block gets a name of its own. Two blocks of one name each printed the elements of both.
- A block copied together with its elements takes them along. The copies stayed in the first block.
- A block keeps its elements when it is renamed. They were no longer printed per row.
- From the canvas to the flow, the elements of a block stay behind their block. They came before everything else.
- `Add` / `Table` starts with the first table of the class and two of its columns. It named `T_ITEMS`, `POS` and `TEXT` whatever the class has.

Files and messages:

- A class that was exported and imported comes out as it went in. The export added an empty line, and an ABAP Doc comment in front of the class or a comment between its two parts was lost.
- The buttons for the font and the background are shown whole at the usual width of the pane, and so are `Remove the image`, `on every page` and a position of 100 mm or more. X, Y and each part of the header and the footer have a row of their own.
- The three tab strips have a name for a screen reader.
- `Download PDF` says that a form does not print. It handed over the printout of the form before.
- `Export` writes the implementation under the name the class has now, and once. After a rename in the code editor it kept the old name, and a whole class typed there was followed by the implementation of the one before.
- JSON sample data: `2026-03-01`, `2026-03-01T14:05:09` and `14:05:09` fill a date and a time. A date became `2026-03-`.
- The message above the class code changes with the code. It stayed when another message took its place.
- A form that cannot go onto the canvas stays a form of the flow. It became a canvas with every element in its top left corner.

Dynamic layout page:

- `blocks.abap` keeps the line breaks of a text. They became blanks.
- A character outside the basic plane, as some Japanese names have, is no longer broken where a text is split into pieces.
- A `|` in a value stays in its cell. It split the cell, and the table was refused as "Invalid block".
- An empty field (`null`) prints nothing. It printed `null`.
- The same logo can be chosen again after `Remove logo`.

Built with abap-pdf 0.11.1 and abap-layout 0.3.1.

## 0.3.1

- `Sample values` takes JSON that begins with a line end or a tab. It was refused as "no JSON object".
- The list of names the class does not declare is complete: a name that begins another one of the list, `MENGE` next to `MENGE_OLD`, was left out.
- A drag on the canvas keeps the column titles of a table as they were typed. A `|` in one became a blank.
- `Declare in the class` is not offered for a name of more than 30 characters, which no attribute can have.
- Dynamic layout page: closing the file dialog without a file says nothing, where an import said "Cannot read properties of undefined (reading 'size')"; the same layout file can be imported twice; `Add block` stops at the 80 blocks a saved layout is restored with.
- Dynamic layout page: `Show if field has a value` shows the block for the number 0. It was hidden, as for an empty field.
- abaplint 2.120.154, with every rule on that fits the code.

Dynamic layout page:

- `blocks.abap` has no line over 255 characters, the longest ABAP takes. A paragraph of some length or a table with many columns was written on one line - 635 characters for a paragraph of nine sentences. A text is now written in pieces of 100 characters joined with `&&`, as string literals, and every cell of a row on its own line.
- Restore says "No layout saved in this browser" when there is none. It showed "Cannot read properties of null (reading 'schema')".
- A layout file whose blocks lack their texts, or with an unknown font, color or logo, is refused as "Invalid layout". It was taken, and every refresh then failed with "Cannot read properties of undefined (reading 'replace')" until the page was reloaded.

Built with abap-pdf 0.11.0: an empty barcode no longer ends the preview, and a tab or a zero-width space no longer prints as `?`. The list of problems names a block inside a block, which is not printed.

## 0.3.0

Add dynamic data-bound layouts to the existing browser designer with PDF, Word, HTML, JSON and ABAP block export. Keep the fixed form editor and XDP workflow.

## 0.2.0

Align the form editor with the PDF release that adds selected page assembly and tagged structure checks.

## 0.1.2

Align the PDF engine and abap2UI5 framework with the other editors.
