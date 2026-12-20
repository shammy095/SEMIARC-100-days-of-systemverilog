# Usage: python progress.py 61   -> rewrites progress.svg for Day 61
import sys
DAY=int(sys.argv[1]) if len(sys.argv)>1 else 60
W=1000; x0,x1=40,960; L=x1-x0; fill=L*DAY/100
phases=[(12,16,"COMB"),(17,24,"SEQ"),(25,33,"CNT/REG"),(34,38,"FSM"),(39,45,"MEM/UTIL"),(46,52,"SV DATA"),(53,56,"TB"),(57,60,"OOP"),(61,100,"UVM AHEAD")]
ticks="".join(f'<line x1="{x0+L*d/100}" y1="58" x2="{x0+L*d/100}" y2="84" stroke="#0A192F" stroke-width="2"/>' for d in range(10,100,10))
labels="".join(f'<text class="d" x="{x0+L*d/100}" y="104" text-anchor="middle">{d}</text>' for d in range(0,101,10))
ph="".join(f'<text class="p" x="{x0+L*((a-1+b)/2)/100}" y="130" text-anchor="middle">{n}</text><line x1="{x0+L*(a-1)/100}" y1="114" x2="{x0+L*(a-1)/100}" y2="120" stroke="#1E90FF" stroke-opacity=".6"/>' for a,b,n in phases)
svg=f'''<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 {W} 150" width="{W}" height="150" role="img" aria-label="Progress: day {DAY} of 100">
<!-- Regenerate with progress.py, or edit by hand: fill width = 9.2 x DAY, and the DAY text. -->
<defs>
<linearGradient id="g" x1="0" x2="1"><stop offset="0" stop-color="#1E90FF"/><stop offset="1" stop-color="#00E5FF"/></linearGradient>
<linearGradient id="sh" x1="0" x2="1"><stop offset="0" stop-color="#fff" stop-opacity="0"/><stop offset=".5" stop-color="#fff" stop-opacity=".45"/><stop offset="1" stop-color="#fff" stop-opacity="0"/></linearGradient>
<clipPath id="c"><rect x="{x0}" y="58" width="{fill:.1f}" height="26" rx="6"/></clipPath>
</defs>
<style>
.t{{font-family:Consolas,'Courier New',monospace;font-size:18px;letter-spacing:4px;fill:#00E5FF;font-weight:700}}
.s{{font-family:Consolas,'Courier New',monospace;font-size:15px;letter-spacing:2px;fill:#9FB3C8}}
.d{{font-family:Consolas,'Courier New',monospace;font-size:11px;fill:#5FA8D3}}
.p{{font-family:Consolas,'Courier New',monospace;font-size:10px;fill:#9FB3C8;letter-spacing:1px}}
.grow{{animation:grow 1.8s cubic-bezier(.2,.8,.2,1) both;transform-origin:{x0}px 0}} @keyframes grow{{from{{transform:scaleX(0)}}}}
.shine{{animation:shine 2.6s ease-in-out infinite}} @keyframes shine{{from{{transform:translateX(-160px)}}to{{transform:translateX({fill+40:.0f}px)}}}}
.head{{animation:pulse 1.4s ease-in-out infinite}} @keyframes pulse{{0%,100%{{opacity:.35}}50%{{opacity:1}}}}
</style>
<rect width="{W}" height="150" rx="14" fill="#0A192F"/>
<text class="t" x="{x0}" y="38">PROGRESS</text>
<text class="s" x="{x1}" y="38" text-anchor="end">DAY {DAY} / 100  ·  {DAY}%</text>
<rect x="{x0}" y="58" width="{L}" height="26" rx="6" fill="#06101F" stroke="#1E90FF" stroke-opacity=".5"/>
<g class="grow"><rect x="{x0}" y="58" width="{fill:.1f}" height="26" rx="6" fill="url(#g)"/></g>
<g clip-path="url(#c)"><rect class="shine" x="{x0}" y="58" width="120" height="26" fill="url(#sh)"/></g>
{ticks}
<circle class="head" cx="{x0+fill:.1f}" cy="71" r="9" fill="#00E5FF" opacity=".6"/>
{labels}
{ph}
</svg>'''
open("progress.svg","w").write(svg)
