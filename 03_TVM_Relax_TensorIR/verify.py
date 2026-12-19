"""在 run.sh 结束后检查本轮记录的项目、规模与实际结果。"""
import os
from pathlib import Path
import re
root = Path(os.getenv("RESULTS","out"))
def read(name):
    return (root/name).read_text()
def checks(lab, names):
    lines = [line for line in read(lab+".log").splitlines() if " PASS max_abs =" in line]
    assert [line.split(" (")[0] for line in lines] == names, lines
    return lines
assert read("plain.log").splitlines() == ["0 -1 -1","1 4 3","2 -6 -3","[[0, 1, 0, 0], [0, 3, 0, 2]]"]
checks("graph","numpy torch export input legal group fused scheduled".split())
assert "R.matmul(" in read("relax.txt")
assert read("legal.txt").count("R.call_tir(")==3
assert read("fused.txt").count("R.call_tir(")==1
assert "i1_0" in read("scheduled.txt")
assert "define " in read("cpu.ll") and ".text" in read("cpu.s")
names="y h q k v score prob ctx merged r t gate up mix".split()
checks("decoder",[label+" "+name for label in ("export","TVM") for name in names]+["decode"])
assert "R.matmul(" in read("decoder_relax.txt")
checks("array8",["tile"])
tags="base split order tile parallel vector read at write reverse".split()
checks("loops",tags)
lines=checks("schedule",tags*2)
for i,n in enumerate((4,256)):
    for j,tag in enumerate(tags):
        assert f"({n}, {n})" in lines[10*i+j]
        assert "T.sblock" in read(f"{n}_{tag}.txt")
times=re.findall(r"median_ms ([0-9.eE+-]+)",read("schedule.log"))
assert len(times)==10 and all(float(t)>0 for t in times)
print("PASS · Python trace, 68 numerical comparisons, IR and 10 timings")
