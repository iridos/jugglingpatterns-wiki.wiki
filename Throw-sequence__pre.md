This is a page documenting wiki internal thins.

Preformatted text using \"pre\" tags are used to show throw sequences as
text, making the pages more weightlight an robust to loss of images.

On narrow screens - i.e. mobile devices, the preformatted text gets
broken into two lines, making the sequences very hard to read.

As a solution, a css class was added to
[MediaWiki:Common.css](MediaWiki:Common.css "wikilink") that prevents
these line breaks.

Because not only throw sequences may use \"pre\" tags, the throw
sequences should be put in the \"throw-sequence\" class:

`<pre class="throw-sequence">`
