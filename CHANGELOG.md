# Changes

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
