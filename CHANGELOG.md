# Changelog

## 1.1.0 (3 January 2027)

The voice is now [Kanti Tiny 1.1.1](https://github.com/kantiai/kanti-tts/blob/main/CHANGELOG.md).

- **Made several times faster.** On one thread of an Apple M4 the 50 reference sentences, 128.5 seconds of speech, take 0.3 seconds instead of 1.9. Intel, AMD and 64-bit Arm processors all have a fast path, and it is on by itself.
- It uses about 0.9 MB more memory for that.
- The voice has not changed. The 50 reference sentences give the same samples as before.

## 1.0.4 (1 January 2027)

The voice is now [Kanti Tiny 1.0.4](https://github.com/kantiai/kanti-tts/blob/main/CHANGELOG.md).

- **Short lines are right again.** The last version read some of them worse than the one before. `10-20kg` is "ten to twenty kilograms", a timer of `45:30` is "forty five thirty", and `the CPU's fan`, `Schedule IV`, "the sensor read 20 degrees" and "live album" sound right.
- **Counts are not fractions.** `Page 1/10` is "one of ten", and `Room 1/8` is "one eight". `5/8 inch` and `3/4in` are read as fractions.
- **Words that look like short forms.** "The answer is no. 3 tries left." keeps its "no", and "Call Max." stays a name.
- The voice has not changed. The 50 reference sentences give the same samples as before.

## 1.0.2 (1 January 2027)

The voice is now [Kanti Tiny 1.0.2](https://github.com/kantiai/kanti-tts/blob/main/CHANGELOG.md).

- **Better reading.** Dates, times with seconds, ratios, fractions, math signs, prices, web and network addresses, units and more accented letters are read better. Prices and negative readings were contributed by [langrenlibai](https://github.com/langrenlibai). Accented letters were reported by [rxolve](https://github.com/rxolve), and network addresses, seconds and device initials by [gtxaspec](https://github.com/gtxaspec).
- The 50 reference sentences give the same samples as before.

## 1.0.1 (31 December 2026)

- First release.
