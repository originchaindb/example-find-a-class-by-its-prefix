# Find a class by its prefix

**Language school** · [Watch the animated Workbench lesson](https://originchaindb.com/university/#2908) · [Market Store](https://originchaindb.com/university/animated/market-store/index.html#find-a-class-by-its-prefix)

**What if you only remember the first letters?** A student remembers the class code starts with E N. A prefix search can find their options without an exact code.

Think of a folder labelled with two letters. The percent sign makes room for whatever follows those letters.

## Get the project

Use Python 3.12. The included sample is fictional. You can start with the offline preview without credentials.

```sh
git clone https://github.com/originchaindb/example-find-a-class-by-its-prefix.git
cd example-find-a-class-by-its-prefix
python3 -m venv .venv
source .venv/bin/activate
python run.py --check
```

On Windows activate the environment with `.venv\Scripts\Activate.ps1`. The preview uses SQLite in memory. For the actual OriginChainDB exercise, continue below.

## Sample data

The editable input is [sample.json](sample.json). Each row has a unique `id`.

| id | language | week |
| --- | --- | --- |
| EN1 | English | 1 |
| EN2 | English | 2 |
| ES1 | Spanish | 1 |
| FR1 | French | 1 |

## Connect OriginChainDB

1. Create or choose a **development** database in [OriginChainDB](https://originchaindb.com/). Open **Connect** and copy its complete HTTPS database URL. Use a database access token that can create, insert into and read the sample table. Leave production data out of the exercise.
2. In a Bash or Zsh terminal, install the [Python SDK](https://github.com/originchaindb/originchaindb-python) and set the connection for this session. Paste the token at the hidden prompt. Keep it out of files and source control.

```sh
python -m pip install -r requirements.txt
export OC_URL='https://replace-with-the-database-address-from-Connect'
printf 'Database token > '
read -rs OC_TOKEN
echo
export OC_TOKEN
python run.py --live --load --check
```

3. The first load creates `unishop.classes` and inserts the sample. Rerun with `python run.py --live --check` to read it without loading again. If a load fails partway, inspect that table first and start the exercise in a fresh sandbox. The script never drops an existing table.
4. To follow along in Workbench instead, open SQL and run [workbench.sql](workbench.sql) one statement at a time. Skip CREATE and INSERT if the sample already exists.

## Read the results

### 1. Inspect the data

```sql
SELECT id, language
FROM unishop.classes
ORDER BY id;
```

Read the code beside each language. The Spanish class starts with E too, but its second letter is different.

### 2. Answer the question

```sql
SELECT id, week
FROM unishop.classes
WHERE id LIKE 'EN%'
ORDER BY week;
```

Match the full prefix. The two English classes appear in week order, and Spanish stays out.

```json
[
  {
    "id": "EN1",
    "week": 1
  },
  {
    "id": "EN2",
    "week": 2
  }
]
```

[expected.json](expected.json) contains both results captured on OriginChainDB. The check compares row values and counts without requiring a particular display order.


## Try a change

Shorten the prefix to just E. Which extra course would slip into the results?

Edit a local copy of `sample.json` and run `python run.py`. Leave off `--check` when you change the input. For a new connected run, use a fresh development database. Clear the terminal variables when you finish with `unset OC_TOKEN OC_URL`.
