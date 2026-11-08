# TallyLock Receipts Board

The public registry behind the [Receipts Board](https://triplepasslabs.com/tallylock/board/). Every entry is a [TallyLock](https://github.com/TriplePassLabs/tallylock) plan: the locked setup, every recorded attempt including failures, and the claim line those attempts produce. The board rebuilds from this repository, and every entry is rechecked from these files alone.

## What the board shows

- The claim line for each entry, with the number of runs behind it.
- Entries whose difference is within the noise are grouped as ties.
- Entries with a different dataset, harness, prompt or decoding setup carry a warning instead of a rank.
- The trust label says what each entry can show: `anchored` (timestamped by public services and Bitcoin), `signed` or `declared` (imported, not independently timestamped).

A receipt shows that the plan, the attempts and their outputs existed by a stated time and were not changed later. It does not show that an evaluation ran honestly, which model was used, or that no attempts happened outside the tool.

## Check it yourself

```sh
pipx install tallylock
git clone https://github.com/TriplePassLabs/tallylock-board
tallylock registry verify tallylock-board/registry
tallylock board tallylock-board/registry --out board-site
```

## Add an entry

1. Record your runs: `tallylock run --repeat 5 -- python eval.py --seed {seed}`, then `tallylock score`.
2. Add the plan to a fork of this repository:
   `tallylock registry add registry /path/to/your/repo PLAN_ID --title "Model X on benchmark Y" --trust anchored --submitted-by "your name"`
3. Open a pull request. The check below reruns `tallylock registry verify` on every pull request.

Exported plans include each run's full output. Remove anything private before you submit.

## License

Board code and documentation: Apache-2.0. Each entry remains the work of its submitter, who publishes it here under the same terms.
