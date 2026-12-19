import os
from pathlib import Path
import numpy as np
import torch
import tvm
from tvm import relax as R
from tvm.relax.frontend.torch import from_exported_program

out = Path(os.getenv("RESULTS", "out"))  # 默认保存到当前目录下的 out
out.mkdir(exist_ok=True, parents=True)

def save(name, value):
    (out / name).write_text("\n".join(line.rstrip() for line in str(value).splitlines()).rstrip() + "\n")  # 将对象的文本表示落盘

def check(name, actual, expected):
    np.testing.assert_allclose(actual, expected, rtol=1e-4, atol=1e-4)
    print(name, actual.shape, "PASS max_abs =", np.max(abs(actual - expected)))
