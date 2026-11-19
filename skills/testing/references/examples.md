# Testing examples

Worked examples for `jiance-stack:testing`. Each shows the same loop: narrowest test, failing run quoted,
smallest change, passing run quoted. Outputs are trimmed to the lines a report should quote.

## Language-agnostic shape

1. Pick one behaviour and one hand-checked example: input year `2024`, month `2`, expected output `29`.
2. Write a test that calls the real function with that input and compares with the literal.
3. Run only that test. Expected: it fails, and the message shows the behaviour is missing (wrong value or
   missing name), not a broken test.
4. Write the smallest code that returns the right value for the cases the tests name.
5. Run that test, then the project's full suite. Quote both.

## Python (pytest): new feature

Test first, in `tests/test_calendar.py`:

```python
import pytest

from dates.calendar import days_in_month


@pytest.mark.parametrize("year, month, expected", [
    (2023, 1, 31),
    (2023, 2, 28),
    (2024, 2, 29),
    (2023, 4, 30),
])
def test_days_in_month(year, month, expected):
    assert days_in_month(year, month) == expected


def test_days_in_month_rejects_month_13():
    with pytest.raises(ValueError):
        days_in_month(2023, 13)
```

First run fails on the missing name. Add a stub `def days_in_month(year: int, month: int) -> int: return 0` and
run again so the assertion itself is shown failing:

```text
$ python -m pytest tests/test_calendar.py -k days_in_month
FAILED tests/test_calendar.py::test_days_in_month[2023-1-31] - assert 0 == 31
FAILED tests/test_calendar.py::test_days_in_month_rejects_month_13 - Failed: DID NOT RAISE <class 'ValueError'>
5 failed in 0.03s
```

Smallest change, in `dates/calendar.py`:

```python
_DAYS = [31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31]


def is_leap(year: int) -> bool:
    return year % 4 == 0 and (year % 100 != 0 or year % 400 == 0)


def days_in_month(year: int, month: int) -> int:
    """Return the number of days in month (1-12) of year, Gregorian calendar."""
    if not 1 <= month <= 12:
        raise ValueError(f"month out of range: {month!r}")
    if month == 2 and is_leap(year):
        return 29
    return _DAYS[month - 1]
```

Passing run, then the suite:

```text
$ python -m pytest tests/test_calendar.py -k days_in_month
5 passed, 2 deselected in 0.02s
$ python -m pytest
7 passed in 0.03s
```

## Go (`go test`): bug fix with a regression test

Bug: `IsLeap(2000)` returns false because the 400-year rule is missing, so February 2000 gets 28 days.

Regression test first, in `dates/calendar_test.go`, table-driven with literal expectations:

```go
func TestIsLeap(t *testing.T) {
	tests := []struct {
		year int
		want bool
	}{
		{2024, true},
		{2023, false},
		{1900, false},
		{2000, true},
	}
	for _, tt := range tests {
		if got := IsLeap(tt.year); got != tt.want {
			t.Errorf("IsLeap(%d) = %v; want %v", tt.year, got, tt.want)
		}
	}
}
```

Failing run, for the right reason (the bug, not a compile error):

```text
$ go test ./dates -run TestIsLeap
--- FAIL: TestIsLeap (0.00s)
    calendar_test.go:16: IsLeap(2000) = false; want true
FAIL
```

Smallest fix: a year divisible by 400 is a leap year. Passing run, then the suite:

```text
$ go test ./dates -run TestIsLeap
ok      example.com/calendar/dates 0.004s
$ go test ./...
ok      example.com/calendar/dates 0.005s
```

## Substitute instead of a bad test

Change: the page heading font size in a stylesheet. A test asserting the CSS value only repeats the source (it mirrors
the implementation) and there is no visual test harness, so the check is a checklist item. Recorded in
`docs/test-checklist.md`:

```markdown
- [ ] Page heading renders at the new size on the home page (open the page, inspect the heading).
  Why manual: an automated test would only repeat the CSS value; no visual test harness in this project.
```

Reply line: "No automated test: a test of the CSS value would only mirror the source. Substitute: checklist item in
docs/test-checklist.md, with the reason written there."
