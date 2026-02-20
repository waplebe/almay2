# Выгрузка Almay2 на GitHub

Папка проекта: `Almay2` (без кириллицы в пути). Пуш можно делать прямо из неё.

## Вариант 1: Пуш из этой папки (Almay2)

Открой **PowerShell** или **Терминал**:

```powershell
cd "c:\Users\bookf\OneDrive\Desktop\Almay2"
git add -A
git status
git commit -m "Almay2 v2: SIMBIOZ full TZ, docs, deploy" --allow-empty
git branch -M main
git remote remove origin 2>$null; git remote add origin https://github.com/waplebe/almay2.git
git push -u origin main
```

Подставь свой GitHub-логин вместо `waplebe`, если репо под другим аккаунтом.

---

## Вариант 2: Через клон (если пуш из Almay2 не проходит)

## Шаг 1: Клонировать репо

```powershell
cd C:\
git clone https://github.com/waplebe/almay2.git almay2-local
cd almay2-local
```

## Шаг 2: Скопировать в клон весь код из Almay2

```powershell
$src = "c:\Users\bookf\OneDrive\Desktop\Almay2"
Get-ChildItem $src -Force | Where-Object { $_.Name -ne ".git" } | ForEach-Object {
    Copy-Item $_.FullName -Destination "C:\almay2-local\$($_.Name)" -Recurse -Force
}
```

## Шаг 3: Закоммитить и запушить

```powershell
cd C:\almay2-local
git add -A
git status
git commit -m "Almay2 v2: SIMBIOZ full TZ, docs, deploy"
git branch -M main
git push -u origin main
```

После этого на https://github.com/waplebe/almay2 должен появиться код.

---

## Если репо almay2 на GitHub ещё не создан

1. Зайди на https://github.com/new  
2. Repository name: **almay2**  
3. Public, **не** добавляй README / .gitignore  
4. Create repository  
5. Затем выполни **Шаг 1** с твоим логином вместо `waplebe` (например `git clone https://github.com/YOUR_USERNAME/almay2.git almay2-local`).
