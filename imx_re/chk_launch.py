import subprocess, ctypes
for cmd in [
    [r"C:\Users\speak\.gemini\antigravity\scratch\ImageMixerWin11\ImageMixerWin11.exe", "--app", "ImageMix"],
    [r"C:\Users\speak\.gemini\antigravity\scratch\ImageMixerWin11\app\ImageMix.exe"],
]:
    try:
        p = subprocess.Popen(cmd, cwd=r"C:\Users\speak\.gemini\antigravity\scratch\ImageMixerWin11\app")
        rc = None
        try: rc = p.wait(3.0)
        except subprocess.TimeoutExpired:
            print("RUNNING STILL:", cmd[0])
            p.terminate()
            continue
        print(f"EXITED: {cmd[0]} rc={rc} (0x{rc & 0xFFFFFFFF:08X})")
    except Exception as e:
        print(f"ERROR: {cmd[0]} -> {e}")
