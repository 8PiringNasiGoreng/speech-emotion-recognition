# Voice journal project criteria

Current purpose: help people who prefer speaking to typing record and reflect on
personal experiences. The workflow is speak, review/correct text, choose one's own
feeling, optionally save, and revisit entries. Model-estimated tone is a separate
reflection cue, never a diagnosis or a substitute for the user's own account.
This purpose and benefit still need validation with real target users.

The COMP6822001 rubric remains applicable:
- Local continuous ASR and partial text: verified through the Windows launcher
  and Chrome with synthetic speech. See the [demo capture](../docs/voice-journal-demo.png)
  and validate longer sessions with target users.
- Real user/problem: recruit relevant volunteers who would actually use a voice journal.
- Technical evaluation: the [ASR report](evaluation/REPORT.md) records paired
  clean and noisy WER against published scripts, responsiveness, and examples of
  word errors. Longer live microphone sessions remain a separate evaluation need.
- User evaluation: at least five relevant real participants; observe speaking,
  correcting, self-labeling, saving and reopening. Ask whether the tone suggestion
  is helpful or misleading and whether storage/privacy behavior is understood.
- Report: Introduction, Fundamentals, System Design, Implementation, Technical
  Experiment, User Testing, Discussion, and Conclusion. Include screenshots of
  the running app, experimental evidence, actual user feedback, and the AI usage
  log and declaration.

Tests verify implementation behavior, not journaling benefit or well-being outcomes.
Acted-corpus emotion accuracy is not live-journal accuracy. Use non-sensitive test
entries and retain participants' personal content only with their permission.
