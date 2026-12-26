# Changes

## Unreleased

- `Sample values` takes JSON that begins with a line end or a tab. It was refused as "no JSON object".
- The list of names the class does not declare is complete: a name that begins another one of the list, `MENGE` next to `MENGE_OLD`, was left out.
- A drag on the canvas keeps the column titles of a table as they were typed. A `|` in one became a blank.
- `Declare in the class` is not offered for a name of more than 30 characters, which no attribute can have.
- Dynamic layout page: closing the file dialog without a file says nothing, where an import said "Cannot read properties of undefined (reading 'size')"; the same layout file can be imported twice; `Add block` stops at the 80 blocks a saved layout is restored with.
- Dynamic layout page: `Show if field has a value` shows the block for the number 0. It was hidden, as for an empty field.
- abaplint 2.120.154, with every rule on that fits the code.

## 0.3.1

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
