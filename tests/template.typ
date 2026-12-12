#import "../template.typ": corollary, definition, notes, theorem

#show: notes.with(title: "Template check", author: "RL-Notes", semester: "测试")

= Mixed text
== Environments

#definition[策略 Policy][状态到动作的映射。] <policy>
#theorem[回报][见 @policy 与 @reward。] <result>
#corollary[特例][见 @result。]

$ G_t = R_(t+1) + gamma G_(t+1) quad "回报" $ <reward>

*粗体*、_强调_、`policy(状态)`。#footnote[脚注]

```python
def policy(state):
    return 0  # 示例动作
```

#quote(block: true)[检查引文排版。]
