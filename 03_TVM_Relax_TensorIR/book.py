"""从讲义源、项目代码与实测快照排版。"""
from pathlib import Path
import difflib, html, re
from playwright.sync_api import sync_playwright
from pygments import highlight
from pygments.lexers import PythonLexer, LlvmLexer, GasLexer
from pygments.formatters import HtmlFormatter
import pymupdf as pdf
esc=html.escape
D=Path("docs")
Path(".work").mkdir(exist_ok=True)
O=Path("out")
style="""@page{size:A4;margin:17mm 15mm 17mm;@bottom-right{content:"TVM    /    " counter(page);font:9pt sans-serif;color:#187476}}
body{font:10.7pt/1.72 'Noto Sans CJK SC';color:#19354d;margin:0}
h1{font-size:21pt;line-height:1.35;border-top:5px solid #11686c;padding-top:9px;margin:0 0 10px}
h2{font-size:14pt;color:#106562;margin:16px 0 4px;border-left:4px solid #efa33c;padding-left:9px}
h1,h2,h3,small{break-after:avoid}p{margin:6px 0;orphans:2;widows:2}
b,small{color:#a14724}small{display:block;font-size:9pt;margin-top:9px}
pre{margin:3px 0 9px;padding:8px;background:#f2f6fa;font:8.35pt/1.42 'DejaVu Sans Mono','Noto Sans CJK SC';white-space:pre-wrap;overflow-wrap:anywhere;tab-size:4}
pre div{break-inside:avoid;min-height:5px} .ins{background:#d6f6df}.del{background:#ffe1d8}
aside{background:#e1f4f1;padding:8px 11px;margin:9px 0;break-inside:avoid}
table{border-collapse:collapse;width:100%;font-size:9.6pt;margin:8px 0}tr{break-inside:avoid}
td,th{border:1px solid #c2d5df;text-align:center;padding:4px}th{background:#194562;color:white}
.flow{display:flex;align-items:center;justify-content:center;gap:6px;margin:10px 0;break-inside:avoid}
.flow span{background:#dceef7;padding:7px;color:#164265;font-weight:bold;text-align:center;font-size:10pt}
.flow span:nth-child(even){background:#ffe9c8}
em{font-style:normal;color:#146a70;font-weight:bold} .dense{font-size:8.15pt;line-height:1.42}
""" + HtmlFormatter().get_style_defs('pre')
def read(name):
    return (Path(name) if name.endswith(".py") else O/name).read_text().splitlines()
def code(arg,color="",changed=()):
    name,*limits=arg.split()
    a,b=map(int,limits or [1,99999])
    lines=read(name)[a-1:b]
    lex=LlvmLexer if name.endswith(".ll") else GasLexer if name.endswith(".s") else PythonLexer
    raw="\n".join(lines)
    if name.endswith((".log",)) or raw.startswith("["):
        data=esc(raw).splitlines()
    else:
        data=highlight(raw,lex(),HtmlFormatter(nowrap=True)).splitlines()
    label="教学等价循环" if name.startswith("loop_") else "工程源码" if name.endswith(".py") else "实测文件"
    return f"<small>{label}　{name}　L{a}–{a+len(lines)-1}</small><pre>"+"".join(f'<div class="{color if i in changed else ""}">{s}</div>' for i,s in enumerate(data))+"</pre>"
def compare(pair):
    a,b,src=pair.split("|")
    old,new=read(a),read(b)
    x,y=set(),set()
    for op,i,j,k,l in difflib.SequenceMatcher(None,old,new,autojunk=False).get_opcodes():
        if op!="equal":
            x.update(range(i,j));y.update(range(k,l))
    return "<small>改写前 · 橙底为移除或改写行</small>"+code(a,"del",x)+"<small>作者调用 · 在 Python 中改写程序</small>"+code(src)+"<small>改写后 · 绿底为新增或改写行</small>"+code(b,"ins",y)
def table(rows,dense=False):
    s='<table class="dense">' if dense else '<table>'
    for i,row in enumerate(rows):
        tag="th" if i==0 else "td"
        s+=("<thead>" if i==0 else "")+"<tr>"+"".join(f"<{tag}>{esc(x)}</{tag}>" for x in row.split("|"))+"</tr>"
    return s+"</table>"
def grid(n):
    colors=["#bde9e1","#ffe0ae","#d1defb","#f7cdd4"]
    s="<table><tr><th>行 / 列</th>"+"".join(f"<th>{j}</th>" for j in range(n))+"</tr>"
    for i in range(n):
        s+=f"<tr><th>{i}</th>"
        for j in range(n):
            g=i//2*2+j//2 if n==4 else i*2+j
            label=f"C[{i},{j}]" if n==4 else f"块 {i}{j}　行 {8*i}–{8*i+7}　列 {8*j}–{8*j+7}"
            s+=f'<td style="background:{colors[g]}">{label}</td>'
        s+="</tr>"+("</thead>" if i==0 else "")
    return s+"</table>"
tags="base split order tile parallel vector read at write reverse".split()
def step(tag):
    i=tags.index(tag)
    a,b=[(0,0),(27,28),(29,30),(31,33),(34,35),(36,37),(38,39),(40,41),(42,43),(44,45)][i]
    s=compare(f"4_{tags[i-1]}.txt|4_{tag}.txt|schedule.py {a} {b}") if i else code("4_base.txt")
    s+=code("loop_"+tag+".txt")
    return s+"<aside>"+" · ".join(l for l in read("schedule.log") if l.startswith(tag+" ("))+"</aside>"
def body(lines):
    s=""
    for line in lines:
        if not line:continue
        t=line[1:]
        if line.startswith("="):s+='<aside style="text-align:center;font:14pt DejaVu Serif">'+t+"</aside>"
        elif line.startswith("@"):s+=code(t)
        elif line.startswith("~"):s+=compare(t)
        elif line.startswith("$"):s+=step(t)
        elif line.startswith("%"):s+=grid(int(t))
        elif line.startswith("|"):s+=table(t.split(";"))
        elif line.startswith(">"):s+='<div class="flow">'+" → ".join("<span>"+esc(x)+"</span>" for x in t.split("|"))+"</div>"
        elif line=="MAP":s+=table(Path("mapping.tsv").read_text().replace("\t","|").splitlines(),True)
        elif line.startswith("?"):
            q1,q2,a1,a2=t.split("|")
            s+=f"<h2>合上文件再试一次</h2><p>① {q1}</p><p>② {q2}</p><aside>① {a1}<br>② {a2}</aside>"
        else:
            tag={"#":"h2","!":"aside"}.get(line[0],"p")
            s+=f"<{tag}>"+esc(line if tag=="p" else t)+f"</{tag}>"
    return s
with sync_playwright() as p:
    browser=p.chromium.launch(executable_path="/usr/bin/chromium")
    page=browser.new_page()
    for section in Path("book.txt").read_text().strip().split("=== ")[1:]:
        title,*lines=section.splitlines()
        markup=f'<!doctype html><html lang="zh-CN"><meta charset="utf-8"><style>{style}</style><body><small>ASIC / NPU　·　编译器实验室　　 03　　RELAX + TENSORIR</small><h1>{title}</h1>'+body(lines)
        if title[:2] in ("05","09"):
            markup+="<style>body{line-height:1.62}pre{line-height:1.36}td,th{padding:3px}</style>"
        page.set_content(markup)
        page.evaluate("document.fonts.ready")
        assert page.evaluate("Array.from(document.querySelectorAll('pre,table')).every(e=>e.scrollWidth<=e.clientWidth+2)")
        file=D/(title[:2]+".pdf")
        page.pdf(path=str(file),print_background=True,prefer_css_page_size=True,outline=True)
        doc=pdf.open(file)
        print(title,len(doc),[len(pg.get_text()) for pg in doc])
        for i,pg in enumerate(doc):
            pg.get_pixmap(matrix=pdf.Matrix(.32,.32)).save(f".work/{title[:2]}-{i:02}.png")
    browser.close()
