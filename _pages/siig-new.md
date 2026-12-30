---
layout: page
title: SIIG
description: Spatial Intelligent and Interaction Group.
permalink: /siig/
nav_title: group
nav: true
nav_order: 2
# In papers.bib, siig_featured={true} selects the papers visible before expansion.
# Use siig_featured={SLAM} to feature only in SLAM and collapse in other areas.
# Without any selections, show the newest 3 except those marked siig_featured={false}.
areas:
  - name: SLAM
    cn: 同步定位与建图
    # description: Track camera motion and build 3D maps, even in dynamic scenes or low light.
    # completed: ["Vox-Fusion++"]
    # ongoing: ["CUS-SLAM", "AGC-SLAM"]
  - name: Localization
    cn: 定位
    # description: Recognize familiar places across viewpoints and learn new ones without forgetting earlier visits.
    # completed: ["DC-VLAQ"]
    # ongoing: ["VIPeR++", "RLBEV-Loc", "RGB-CVPR", "MM-CVPR", "GSACE-Loc"]
  - name: Reconstruction
    cn: 三维重建
    # description: Recover 3D geometry across different environments and model how scenes change over time.
    # completed: []
    # ongoing: ["LHF", "AGC-MM"]
  - name: Representation
    cn: 场景表示
    # description: Study how neural fields and Gaussian primitives represent scenes for autonomous robots.
    # completed: ["CUS-GS"]
    # ongoing: ["CUS-GS++"]
  - name: Interaction
    cn: 交互
    # description: Explore how an agent can choose its next viewpoint to learn more about a scene.
    # completed: []
    # ongoing: ["ActiveGS"]
  - name: Other research
    cn: 其他方向
    # description: Explore radar perception, optical flow, in-sensor computing and brain–computer interfaces.
    # completed: []
    # ongoing: []
---

## About

<img src="/assets/img/siig.png" alt="SIIG Logo" style="float:right; height:6rem; max-width:12rem; margin:-10rem 1rem 1rem 1rem;" />

The **SIIG (Spatial Intelligent and Interaction Group)** is a research group under [Zhejiang Provincial Key Laboratory of BCCITA](https://research.hdu.edu.cn/2026/0311/c11945a290176/page.htm) and [Institute of Cognitive Computing and Intelligent Interaction](https://cs.hdu.edu.cn/12277/list.htm). 

Our primary research areas focus on the intersection of spatial intelligence and embodied intelligence. We approach problems through three guiding principles—**unified** systems, **generalized** methods, and **robust** performance. Key topics include SLAM, localization, reconstruction, representation, interaction, and related fields.

我们的主要研究方向聚焦空间智能与具身智能的交叉，围绕系统的**统一性**、**通用性**和**鲁棒性**这三个方面开展研究工作。主要研究方向包括 SLAM、定位、重建、表示、交互以及其他相关方向。

<style>
#siig-areas{margin:2rem 0 3rem;--line:var(--global-divider-color);--accent:var(--global-theme-color)}
#siig-areas .areas-grid{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:18px;margin-top:1.2rem;align-items:stretch}
#siig-areas .area{border:1px solid var(--line);border-radius:15px;overflow:hidden;background:var(--global-card-bg-color);box-shadow:0 4px 16px #24133808}
#siig-areas .area-top{min-height:96px;box-sizing:border-box;padding:20px;background:linear-gradient(110deg,#aa4cbc09,#a65bcc19);position:relative}
#siig-areas h3{font-size:1.45rem;font-weight:550;letter-spacing:-.035em;margin:0 0 4px}
#siig-areas small{font-size:13px;opacity:.75;letter-spacing:.04em}
#siig-areas svg{position:absolute;right:3%;top:9%;height:82%;width:32%;color:var(--accent)}
#siig-areas .area-body{padding:16px 20px 18px}
#siig-areas p{font-size:14px;line-height:1.55;margin:0 0 12px;min-height:3.1em}
#siig-areas .paper-label{display:flex;flex-wrap:wrap;align-items:center;gap:4px 7px;min-width:0;overflow-wrap:anywhere}
#siig-areas .tag{display:inline-flex;align-items:center;gap:4px;font-size:11px;font-weight:400;color:var(--global-text-color);line-height:1.5;padding:1px 6px;border-radius:6px;background:#df546318}
#siig-areas .Generalized{background:#1aaa8018}
#siig-areas .Robust{background:#4186e818}
#siig-areas .tag:before{content:"";width:7px;height:7px;background:#df5463;border-radius:50%}
#siig-areas .Generalized:before{background:#1aaa80}
#siig-areas .Robust:before{background:#4186e8}
#siig-areas h4{font-size:11px;font-weight:600;text-transform:uppercase;letter-spacing:.11em;margin:17px 0 6px;opacity:.72}
#siig-areas .paper{display:flex;justify-content:space-between;align-items:baseline;gap:6px;padding:8px 0;border-top:1px solid var(--line);font-weight:500;font-size:14px;color:var(--accent)}
#siig-areas .venue{flex-shrink:0;max-width:40%;overflow-wrap:anywhere;font-size:12px;font-weight:400;color:var(--global-text-color);opacity:.77;text-align:right}
#siig-areas summary{cursor:pointer;font-size:13px;color:var(--accent);padding:5px 0}
#siig-areas .chip{display:inline-block;border:1px solid var(--line);border-radius:6px;font-size:12px;padding:3px 8px;margin:3px 4px 0 0}
@media(max-width:720px){#siig-areas .areas-grid{grid-template-columns:1fr}#siig-areas p{min-height:0}}
@media(max-width:390px){#siig-areas svg{width:24%}}
</style>

<section id="siig-areas">
<h2>Research Areas</h2>
<div class="areas-grid">
{% assign research = page.areas | siig_papers %}
{% for area in research %}
<div class="area">
<div class="area-top">
<svg viewBox="0 0 120 100" fill="none" stroke="currentColor" stroke-width="1.4" stroke-linejoin="round" aria-hidden="true">
{% case forloop.index %}
{% when 1 %}
<path opacity=".23" d="M5 61l57-32 54 28-57 33zM18 54l54 29M31 47l54 29M44 40l54 29M19 69l57-33M32 76l57-33M45 83l57-33"/>
<path d="M19 61Q37 38 52 56T98 49L86 48M98 49l-4 12M37 45V21l14-8 14 7v23l-14 8zM37 21l14 7 14-8M51 28v23"/>
<circle cx="19" cy="61" r="3" fill="currentColor"/>
{% when 2 %}
<ellipse cx="60" cy="71" rx="49" ry="17" opacity=".35"/><ellipse cx="60" cy="71" rx="30" ry="10" opacity=".65"/>
<path d="M60 71Q38 46 38 33a22 22 0 1 1 44 0Q82 46 60 71Z" fill="currentColor" fill-opacity=".08"/><circle cx="60" cy="33" r="8"/>
{% when 3 %}
{% for n in (0..8) %}<path transform="translate(0 {{ n | times: 5 }})" d="M7 41L26 31 43 34 68 9 82 28 96 25 113 40" opacity=".7"/>{% endfor %}
<path d="M7 41v40M26 31v40M43 34v40M68 9v40M82 28v40M96 25v40M113 40v40"/>
{% when 4 %}
{% for n in (0..10) %}<ellipse cx="60" cy="50" rx="42" ry="17" opacity=".64" transform="rotate({{ n | times: 16 }} 60 50)"/>{% endfor %}
{% when 5 %}
<path d="M60 25l24 13v27L60 78 36 65V38zM36 38l24 14 24-14M60 52v26M14 50a46 35 0 0 1 86-18l-12-3m12 3-1-12M106 51a46 35 0 0 1-86 18l12 3m-12-3 1 12"/>
{% else %}
{% for n in (0..6) %}<path transform="translate(0 {{ n | times: 6 }})" d="M7 34Q18 12 31 34T55 34T79 34T111 34" opacity=".75"/>{% endfor %}
{% endcase %}
</svg>
<h3>{{ area.name }}</h3>
<small>{{ area.cn }}</small>
</div>
<div class="area-body">
<p>{{ area.description }}</p>
{% if area.papers.size > 0 %}
<h4>Publications · {{ area.papers.size }}</h4>
{% for paper in area.papers %}
{% if forloop.index0 == area.visible_count %}<details><summary>Show all {{ area.papers.size }} papers</summary>{% endif %}
<a class="paper" href="{{ paper[2] | escape }}" title="{{ paper[3] | escape }}" target="_blank" rel="noopener"><span class="paper-label"><span>{{ paper[0] | escape }} ↗</span>{% for tag in paper[4] %}<span class="tag {{ tag }}">{{ tag }}</span>{% endfor %}</span><span class="venue">{{ paper[1] | escape }}</span></a>
{% if forloop.last and forloop.index > area.visible_count %}</details>{% endif %}
{% endfor %}
{% endif %}
{% if area.completed.size > 0 %}<h4>Completed</h4>{% for item in area.completed %}<span class="chip">{{ item }}</span>{% endfor %}{% endif %}
{% if area.ongoing.size > 0 %}<h4>Ongoing</h4>{% for item in area.ongoing %}<span class="chip">{{ item }}</span>{% endfor %}{% endif %}
</div>
</div>
{% endfor %}
</div>
</section>


### Supporting Projects
 1. 基于共享多任务低维隐码的空间人工智能系统空间感知能力研究，*国自然青年项目*，2025-2027【<span style="color:red;">统一</span>、<span style="color:green;">通用</span>】；
 2. 具备终生学习能力的机器人通用视觉自主定位技术研究，*浙江省自然青年项目*，2025-2026【<span style="color:green;">通用</span>、<span style="color:blue;">鲁棒</span>】；
 3. 视觉基础模型驱动的 3DGS 通用场景建模与多任务适配研究，*CAD&CG全重实验室开放课题*，2025-2026【<span style="color:red;">统一</span>、<span style="color:green;">通用</span>】；
 4. 面向封闭低光照环境的视-惯-热融合高斯溅射SLAM算法研究，*ICT全重实验室开放课题*，2025【<span style="color:blue;">鲁棒</span>】；
 5. 医疗急救无人机在亚运医疗保障的应用，*杭州亚运会智能应用项目*，2022【<span style="color:blue;">鲁棒</span>】。


### People

- Principal Investigator: Yuhang Ming
<!-- - Dr. Jane Doe – Postdoctoral fellow   -->
<!-- - PhD students: Alice, Bob, …   -->
- Master Students: Liangjun Huang (2026), Junyi Mao (2026), Wenjun Wang (2026), Size Song (2026), Ming Liu (2026), Chenxin Fang (2025), Meiyue Guo (2025), Tingkang Xi (2024), Zhi Zhang (2024).
- Undergraduate Students: Zhengyi Xu (2024), Hanyu Zhu (2023).
- Alumni: 
  - 2026: Di Ma (M.E., HUAWEI, 国家奖学金, 浙江省优秀毕业生) Minyang Xu (M.E., YIQIYIN FINTECH, 国家奖学金, 浙江省优秀毕业生), Jinyi Xu (B.E., Tongji University).
    <div style="text-align:right; margin-top:0.5rem;">
      <img src="/assets/img/graduate-2026.jpg" alt="class of 2026" style="max-width:100%; height:auto; border-radius:0.5rem;" />
      <p style="margin-top:0.5rem; font-size:0.9rem; color:#666;">Class of 2026</p>
    </div>


### Join Us

We’re always looking for motivated students and collaborators. Contact Dr. Ming at `yuhang.ming(at)hdu(dot)edu(dot)cn`.
