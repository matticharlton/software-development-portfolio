"""Portfolio smoke tests using synthetic inputs; no private corpus required."""
import unittest
from corpus_clean import repair_unicode, paragraph_is_prose, clean_book, reflow

class CorpusTests(unittest.TestCase):
    def test_ligatures_and_soft_hyphen(self):
        self.assertEqual(repair_unicode("ﬁne co\u00adoperate"), "fine cooperate")

    def test_empty_corpus(self):
        text, stats = clean_book([])
        self.assertEqual(text, "")
        self.assertEqual(stats["pages_in"], 0)

    def test_reject_numeric_noise(self):
        self.assertFalse(paragraph_is_prose("1234 " * 30))

    def test_accept_natural_prose(self):
        self.assertTrue(paragraph_is_prose("The researchers designed a careful experiment to measure how written language changes across different conditions."))

    def test_reflow(self):
        self.assertEqual(reflow("The river flows\nthrough the valley."), "The river flows through the valley.")

if __name__ == "__main__":
    unittest.main()
