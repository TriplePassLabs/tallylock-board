# TallyLock Receipts Board

The public registry behind the [Receipts Board](https://triplepasslabs.com/tallylock/board/). An entry is one version of an AI eval with every run that [TallyLock](https://github.com/TriplePassLabs/tallylock) recorded, failed runs included. The board is built from these files alone, so anyone can build it again and get the same page.

## What the board shows

- The average score of each entry with its 95% range, the best single run, and the number of runs behind them.
- For an entry with a lock (a fixed list of test cases): the pass rate, a mark for every run, failed runs by name, and the cost and the human interventions when the lock has rules for them.
- Which entries are too close to tell apart.
- Entries in one list only when they have the same test set, harness, prompt and decoding settings. The list is sorted by score. It gives no places, and it says which two are too close to call.
- What stands behind the times: `anchored` (public timestamp services and Bitcoin), `signed`, or `declared` (the submitter says so).
- How many runs the record of an entry has room for. The last runs can be left out before somebody submits, and only a record with exactly its number of runs shows that none is missing.
- What each benchmark asks, in one sentence of this registry's owner (`registry/benchmarks.json`).

A receipt shows that the plan, the runs and the hashes of their outputs existed by a stated time and were not changed later. It does not show that the eval ran honestly, which model was used, or that nothing ran outside the tool.

## Check it yourself

```sh
pipx install tallylock
git clone https://github.com/TriplePassLabs/tallylock-board
tallylock registry verify tallylock-board/registry
tallylock board tallylock-board/registry --out board-site
```

You can also check an entry in your browser: open it on the board and tap "Check it in your browser". The [check page](https://triplepasslabs.com/tallylock/verify/) opens receipt files from your computer too, and sends them nowhere.

## Add an entry

1. Record your runs: `tallylock run --repeat 5 --max-attempts 5 -- python eval.py --seed {seed}`, then `tallylock score`. With `--max-attempts 5` the entry shows that none of the five runs is missing.
2. Add the plan to a fork of this repository:
   `tallylock registry add registry /path/to/your/repo PLAN_ID --title "Model X on benchmark Y" --trust anchored --submitted-by "your name"`
3. Open a pull request. The workflow of this repository then runs `tallylock registry verify` on every entry.

What you publish: the command, the commit, the setup, the score and time of each run, and hashes of the output files. With a lock also the ID and the result of every case. What your eval printed stays with you. Only a plan that is too large for one receipt file is stored as a folder, and that folder holds everything your eval printed. `registry add` says so then. Look through the folder before you publish it.

## License

Code and documentation of the board: Apache-2.0. Each entry remains the work of its submitter, who publishes it here under the same terms.
