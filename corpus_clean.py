"""Turning page text into prose.

A PDF page is a picture of a page, not a paragraph.  Left alone it contributes
running heads, folios, hyphens that exist only because a line ended, index
entries and copyright boilerplate.  A model trained on that learns to produce
running heads.

The passes, in order:

    1. Unicode repair          ligatures, smart punctuation, control characters
    2. Running head/foot strip lines that recur across a third of the book
    3. Folio strip             lines that are only a page number
    4. Structural page drop    tables of contents, indexes, copyright pages
    5. Dehyphenation           re-join words broken across a line
    6. Reflow                  re-join lines broken by the page's width
    7. Quality filter          drop what is not prose
"""

from __future__ import annotations

import re
import unicodedata
from collections import Counter

_LIGATURES = {
    "ﬀ": "ff", "ﬁ": "fi", "ﬂ": "fl", "ﬃ": "ffi",
    "ﬄ": "ffl", "ﬅ": "st", "ﬆ": "st",
}

_PUNCT = {
    "‘": "'", "’": "'", "‚": "'", "‛": "'",
    "“": '"', "”": '"', "„": '"', "‟": '"',
    "′": "'", "″": '"',
    "‐": "-", "‑": "-", "‒": "-", "―": "--",
    " ": " ", " ": " ", " ": " ", " ": " ",
    " ": " ", " ": " ", " ": " ", "﻿": "",
    "­": "",      # soft hyphen: a line-break artefact, never real text
    "​": "", "‌": "", "‍": "",
}

_CTRL = re.compile(r"[\x00-\x08\x0b\x0c\x0e-\x1f\x7f]")

# En and em dashes and curly apostrophes are *kept*: they are part of how a book
# is written, and folding them away flattens the very voice we want to learn.


def repair_unicode(text):
    text = unicodedata.normalize("NFC", text)
    for src, dst in _LIGATURES.items():
        text = text.replace(src, dst)
    for src, dst in _PUNCT.items():
        text = text.replace(src, dst)
    text = _CTRL.sub("", text)
    text = text.replace("\r\n", "\n").replace("\r", "\n")
    return re.sub(r"[ \t]+", " ", text)


_FOLIO = re.compile(r"^\s*[\[\(]?\s*(\d{1,4}|[ivxlcdm]{1,7})\s*[\]\)]?\s*$", re.I)


def _shape(line):
    """A line's 'shape': its text with every digit collapsed to '#'.

    'Chapter 4 - The Wreck  57' and '... 58' share a shape, which is what lets
    us recognise a running head that carries a folio.
    """
    s = re.sub(r"\d+", "#", line.strip().lower())
    return re.sub(r"\s+", " ", s)


def find_running_lines(pages, edge=2, min_frac=0.25):
    """Shapes appearing at the top or bottom of at least ``min_frac`` pages."""
    counts = Counter()
    n = max(1, len(pages))
    for page in pages:
        lines = [ln for ln in page.split("\n") if ln.strip()]
        if not lines:
            continue
        seen = set()
        for ln in lines[:edge] + lines[-edge:]:
            sh = _shape(ln)
            if 3 <= len(sh) <= 80 and sh not in seen:
                seen.add(sh)
                counts[sh] += 1
    threshold = max(3, int(n * min_frac))
    return set(sh for sh, c in counts.items() if c >= threshold)


def strip_page_furniture(page, running, edge=2):
    lines = page.split("\n")
    keep = []
    n = len(lines)
    for i, ln in enumerate(lines):
        stripped = ln.strip()
        near_edge = i < edge + 1 or i >= n - (edge + 1)
        if not stripped:
            keep.append("")
            continue
        if near_edge:
            if _FOLIO.match(stripped):
                continue
            if _shape(ln) in running:
                continue
        keep.append(ln)
    return "\n".join(keep)


_COPYRIGHT_MARKERS = (
    "all rights reserved", "isbn", "library of congress",
    "cataloging-in-publication", "no part of this book",
    "printed in the united states", "first edition",
    "british library cataloguing", "www.", "press.com", "publishers since",
    "typeset in", "cover design by", "printed and bound",
)

_FRONTMATTER_TITLES = (
    "contents", "table of contents", "index", "acknowledgements",
    "acknowledgments", "bibliography", "works cited", "list of figures",
    "list of tables", "about the author", "also by", "copyright", "notes",
    "endnotes", "references", "appendix", "glossary", "permissions",
)

_DOT_LEADER = re.compile(r"\.{4,}\s*\d+\s*$")
_TOC_LINE = re.compile(r"^.{3,70}?[\s.]{2,}\d{1,4}\s*$")
_INDEX_LINE = re.compile(r"^[A-Z][^,]{1,40},\s*(\d{1,4}([-–]\d{1,4})?[,;]?\s*){2,}$")


def classify_page(page):
    """Label a page prose, toc, index, copyright or sparse."""
    text = page.strip()
    if len(text) < 200:
        return "sparse"
    lines = [ln.strip() for ln in text.split("\n") if ln.strip()]
    if not lines:
        return "sparse"

    lower = text.lower()
    head = " ".join(lines[:3]).lower()

    if sum(1 for m in _COPYRIGHT_MARKERS if m in lower) >= 2:
        return "copyright"

    toc_like = sum(1 for ln in lines
                   if _TOC_LINE.match(ln) or _DOT_LEADER.search(ln))
    if toc_like >= max(4, 0.35 * len(lines)):
        return "toc"
    if head.startswith(("contents", "table of contents")) and toc_like >= 2:
        return "toc"

    index_like = sum(1 for ln in lines if _INDEX_LINE.match(ln))
    if index_like >= max(4, 0.30 * len(lines)):
        return "index"

    # An index page the regex missed still gives itself away: a page where more
    # than a fifth of all tokens are bare numbers is a list, not prose.
    tokens = text.split()
    if tokens:
        numeric = sum(1 for t in tokens if t.strip(",.;:()[]").isdigit())
        if numeric / len(tokens) > 0.20 and len(lines) > 8:
            return "index"

    if any(head.strip().rstrip(".:").startswith(t) for t in _FRONTMATTER_TITLES) \
            and len(text) < 900:
        return "sparse"
    return "prose"


_HYPHEN_BREAK = re.compile(r"([A-Za-z]{2,})-\n([a-z]{2,})")


def build_vocab(text, min_count=3):
    counts = Counter(w.lower() for w in re.findall(r"[A-Za-z]{2,}", text))
    return set(w for w, c in counts.items() if c >= min_count)


def dehyphenate(text, vocab=None):
    """Re-join words split across a line break.

    'self-\\nconscious' and 'con-\\nscious' look identical to a regex, so we ask
    the corpus: if the closed form is a word the author uses elsewhere, close
    it; if the hyphenated form is, keep the hyphen; otherwise close it, because
    end-of-line hyphens are far more often breaks than real compounds.
    """
    def repl(m):
        left, right = m.group(1), m.group(2)
        joined = (left + right).lower()
        hyphened = (left + "-" + right).lower()
        if vocab:
            if joined in vocab and hyphened not in vocab:
                return left + right
            if hyphened in vocab and joined not in vocab:
                return left + "-" + right
        return left + right

    prev = None
    while prev != text:                 # handle chains of broken words
        prev = text
        text = _HYPHEN_BREAK.sub(repl, text)
    return text


_SENT_END = re.compile(r'[.!?][\'")\]]*$')
_HEADING = re.compile(r"^(chapter|part|book|section|prologue|epilogue|"
                      r"introduction|preface|foreword|afterword)\b", re.I)


def reflow(text):
    """Join lines a page break split; keep the ones that are real breaks."""
    paragraphs = []
    current = []

    for raw in text.split("\n"):
        line = raw.strip()
        if not line:
            if current:
                paragraphs.append(" ".join(current))
                current = []
            continue

        if _HEADING.match(line) and current:
            paragraphs.append(" ".join(current))
            current = [line]
            continue

        if not current:
            current = [line]
            continue

        prev = current[-1]
        ends_sentence = bool(_SENT_END.search(prev))
        starts_upper = line[:1].isupper() or line[:1] in "\"'“"
        short_prev = len(prev) < 45

        if ends_sentence and starts_upper and short_prev:
            paragraphs.append(" ".join(current))
            current = [line]
        else:
            current.append(line)

    if current:
        paragraphs.append(" ".join(current))

    out = []
    for p in paragraphs:
        p = re.sub(r"\s+", " ", p).strip()
        if p:
            out.append(p)
    return "\n\n".join(out)


def paragraph_is_prose(p, min_chars=60):
    """Reject paragraphs that are not the sort of language we want to model."""
    if len(p) < min_chars:
        # Short lines are usually headings or captions.  Keep dialogue, which is
        # short but genuinely part of the book's voice.
        if not (p.lstrip().startswith(('"', "'")) and len(p) > 20):
            return False

    letters = sum(1 for c in p if c.isalpha())
    if letters / max(1, len(p)) < 0.62:
        return False

    words = p.split()
    if len(words) < 6:
        return False

    mean_len = sum(len(w) for w in words) / len(words)
    if not 2.2 <= mean_len <= 12.0:
        return False

    if re.search(r"(.)\1{9,}", p):            # ........... or ----------
        return False

    if len(words) > 20 and len(set(w.lower() for w in words)) / len(words) < 0.30:
        return False

    if sum(1 for w in words if w.strip(",.;:()[]").isdigit()) / len(words) > 0.25:
        return False
    return True


def clean_book(pages, min_paragraph_chars=60):
    """Run every pass over one book's pages.  Returns ``(text, stats)``."""
    stats = {"pages_in": len(pages), "pages_dropped": 0, "paragraphs_in": 0,
             "paragraphs_kept": 0, "chars_in": sum(len(p) for p in pages),
             "chars_out": 0, "page_classes": {}}

    pages = [repair_unicode(p or "") for p in pages]
    running = find_running_lines(pages)

    classes = Counter()
    kept_pages = []
    for page in pages:
        page = strip_page_furniture(page, running)
        kind = classify_page(page)
        classes[kind] += 1
        if kind != "prose":
            stats["pages_dropped"] += 1
            continue
        kept_pages.append(page)

    stats["page_classes"] = dict(classes)
    if not kept_pages:
        return "", stats

    # Pages joined with a single newline so a paragraph continuing across a page
    # boundary is reflowed back into one paragraph.
    body = "\n".join(kept_pages)
    body = dehyphenate(body, build_vocab(body))
    body = reflow(body)

    paragraphs = [p for p in body.split("\n\n") if p.strip()]
    stats["paragraphs_in"] = len(paragraphs)
    good = [p for p in paragraphs if paragraph_is_prose(p, min_paragraph_chars)]
    stats["paragraphs_kept"] = len(good)

    text = "\n\n".join(good)
    stats["chars_out"] = len(text)
    return text, stats
