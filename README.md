# התאמת FreeFileSync לנטפרי

סקריפט פשוט (קובץ `bat`) שמעתיק את תעודת האבטחה של נטפרי לתיקייה של FreeFileSync, כדי שהתוכנה תעבוד תקין מול הרשת (עדכונים, גיבוי לענן וכו') בלי שגיאות אבטחה.

הסקריפט מריץ אוטומטית את הפקודה המופיעה ב[ויקי של נטפרי](https://netfree.link/wiki/התקנת_תעודה_בתוכנת_FreeFileSync) ל-Windows.

## דרישות

- Windows.
- FreeFileSync מותקנת בנתיב ברירת המחדל (`C:\Program Files\FreeFileSync`).
- תעודת האבטחה של נטפרי מותקנת במחשב (`C:\ProgramData\NetFree\CA\netfree-ca-bundle-curl.crt`).

## שימוש

1. מורידים את `FixFreeFileSync.bat` מעמוד [Releases](https://github.com/Tzadikvtovlo/NetFreeForFreeFileSync/releases/latest) (או ישירות מהמאגר).
2. מריצים את הקובץ. הוא יבקש הרשאת מנהל באופן אוטומטי.
3. בסיום תופיע הודעה אם ההעתקה הצליחה או לא.
4. אם FreeFileSync הייתה פתוחה, סוגרים ופותחים אותה מחדש.

## מה הסקריפט עושה

אם הוא לא מופעל כמנהל, הוא פותח את עצמו מחדש עם הרשאת מנהל ומריץ:

```bat
copy /y "C:\ProgramData\NetFree\CA\netfree-ca-bundle-curl.crt" "C:\Program Files\FreeFileSync\Resources\cacert.pem"
```

## חשוב לדעת

- אחרי עדכון גרסה של FreeFileSync, קובץ התעודות (`cacert.pem`) עלול להידרס — במקרה כזה פשוט מריצים את הסקריפט שוב.
- אם התקנתם את FreeFileSync בנתיב אחר, אפשר לערוך את הנתיב בתוך הקובץ לפני ההרצה.
- הסקריפט מיועד ל-Windows בלבד. למשתמשי Mac יש הוראות ב[ויקי של נטפרי](https://netfree.link/wiki/התקנת_תעודה_בתוכנת_FreeFileSync).
