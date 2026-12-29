# 46 of 200 visits happened

Ten SQL questions about a hospital's bookings, billing and doctors, plus four queries that run fine and give the wrong answer.

![Four pages of the board](report/preview.png)

**[See the full board (PDF)](report/Hospital_Operations_Board.pdf)**

## What I found

- Only **23% of appointments** were completed. Another 51 are still marked "scheduled", though every date has passed.
- **$294,723, or 53% of all billing**, was for no-shows and cancellations.
- Westside Clinic collects **20 cents on the dollar**, about half of Central Hospital's rate.

## The files

| Folder | What's in it |
|---|---|
| `sql/` | My ten queries, one question each |
| `sql/wrong_on_purpose/` | Four queries that look right and aren't. The first line says what each gets wrong. |
| `sql/ai_versions/` | Claude Haiku's SQL for the same questions, written from the table layout and one example row per table |
| `results/` | My saved answers. Questions 3 and 10 list patients by name, so they're left out. |

All ten AI answers matched mine when run on the data.

## Run it

1. Download the [Hospital Management Dataset](https://www.kaggle.com/datasets/kanakbaghel/hospital-management-dataset) from Kaggle.
2. Put its five CSV files in a folder named `data`.
3. Run:

```bash
pip install pandas
python run_queries.py
```

The script prints each answer and checks it against my saved result.

## Limits

It's a small public practice dataset, so treat the findings as a demonstration, not as facts about a real hospital. With 13 to 29 bookings per doctor, no-show rates move a lot on one or two visits.

## Credits

Data: Kanak Baghel on Kaggle. It isn't stored here.

I wrote the questions and queries and checked them against the data. I used Claude to design the board, write the script and draft this page. Code is under the MIT License.
