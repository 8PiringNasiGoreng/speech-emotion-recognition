# Streaming ASR evaluation

## Held-out speech replay on Kaggle

Whisper Base ran locally in CPU INT8 mode with four threads. The app's transcription
engine received 200 ms audio frames at recording speed. The experiment paired the
same 24 held-out clips across clean audio and 10 dB additive white noise. The clips
cover six scripts and 14 speakers from RAVDESS and CREMA-D. The references come
from each corpus's published scripts.

| Condition | Substitutions | Deletions | Insertions | Reference words | Pooled WER |
|---|---:|---:|---:|---:|---:|
| Clean | 7 | 1 | 2 | 140 | **7.14%** |
| 10 dB white noise | 19 | 5 | 9 | 140 | **23.57%** |

| Condition | First text, median / p95 | Final delay, median / p95 | Text before replay ended |
|---|---:|---:|---:|
| Clean | 2.95 s / 3.01 s | 1.23 s / 1.97 s | 11 / 24 |
| 10 dB white noise | 2.94 s / 3.02 s | 1.29 s / 2.11 s | 12 / 24 |

WER increased by **16.43 percentage points** under noise. All recorded edits were
in the 16 CREMA-D clips, where WER went from 10.87% to 35.87%. The eight RAVDESS
clips matched their references in both conditions. That RAVDESS result covers
48 reference words and two scripts per condition.

`1021_IEO_SAD_HI.wav` produced “It's a little clock” in the clean replay and
“That's what I'm going to do” in noise. In `1035_ITH_FEA_XX.wav`, the noisy replay
returned only “Doctor's appointment.” The clean transcript “It's 11 o'clock”
counts as a substitution for the written form “eleven” under the scoring rules.
Pooled WER uses the total word edit count divided by the total reference word count.

First-text latency starts at the beginning of replay and includes leading
silence. Final delay starts at the last frame. Clips lasted 1.67–4.74 seconds.
About half produced text before replay ended, and all produced a nonempty
transcript. The similar median first-text times describe this sample. The
timings cover buffering and inference on Kaggle. They exclude microphone capture,
the browser, WebSocket transport, and concurrent emotion inference. The accuracy
comparison covers acted speech and one synthetic noise condition.

The summary was checked against the 48 per-utterance records by recomputing word
edit distances and latency percentiles. [Evaluation summary](../../evaluation.json) ·
[Utterance records and alignments](../../asr_evaluation/utterances.json) ·
[Utterance CSV](../../asr_evaluation/utterances.csv)

## Preliminary localhost replay

One 23.6-second synthetic English utterance, 48 reference words, two runs per condition. Both ASR and emotion inference active on RTX 4060 Laptop GPU.

| Condition | WER per run | Pooled WER | First text mean (range), s | Stop-to-Done mean, s |
|---|---|---:|---|---:|
| clean | 0.00%, 0.00% | 0.00% | 1.58 (1.01-2.14) | 0.43 |
| noise_20dB | 0.00%, 0.00% | 0.00% | 0.98 (0.97-0.99) | 0.48 |
| noise_10dB | 6.25%, 4.17% | 5.21% | 1.00 (0.99-1.02) | 0.39 |

All six runs returned partial text before Stop and produced emotion estimates without reported emotion errors.

### Observed errors

- noise_10dB, repeat 1: I: (none) -> other; I: (none) -> the; I: (none) -> vibration
- noise_10dB, repeat 2: I: (none) -> the; I: (none) -> vibration

### Interpretation and limits

Stronger synthetic noise increased errors in this fixture. This does not establish human-speech accuracy or performance in real background noise. Zero WER here means a match to this short intended TTS reference, not perfect recognition in general. The reference audio has not been independently human-transcribed.

Timing measures first nonempty output, not first correct output. The first clean run was slower; order, warm-up and runtime variation are confounded with condition. Two repeats cannot establish a noise effect on responsiveness. Completion includes final emotion inference. Browser microphone capture and ngrok are excluded.

There are 96 reference tokens per condition across repeats, but only one unique 48-word utterance. No confidence interval or significance is claimed. See results.json for hypotheses and alignments, results.csv for metrics, environment.json for environment/code hashes, and README.md for reproduction and human-speech follow-up.
