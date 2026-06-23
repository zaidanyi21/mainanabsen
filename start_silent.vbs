Set WshShell = CreateObject("WScript.Shell")
WshShell.CurrentDirectory = "C:\lalang\mainan program\Absensi"
WshShell.Run "python -m uvicorn app.main:app --host 0.0.0.0 --port 8080", 0, False
