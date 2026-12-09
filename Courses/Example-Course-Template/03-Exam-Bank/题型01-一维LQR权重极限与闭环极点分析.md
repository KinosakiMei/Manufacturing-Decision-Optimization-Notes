---
type: exam
course: "Example-Course-Template"
topic: "专题01"
source: "经典考题示例"
difficulty: medium
tags:
  - exam-bank
  - optimal-control
  - example
status: reviewed
---

# 题型01：一维 LQR 权重极限与闭环极点分析

> 关联导览：[[专题01-从极点配置到二次型最优控制]]
> 核心考点卡片：[[LQR与Algebraic Riccati Equation]]

## 1. 题目陈述

考虑一维线性系统 $\dot{x} = a x + u$，其中 $a \in \mathbb{R}$ 为常数。代价函数为

$$
J = \int_0^\infty \left( q x^2 + r u^2 \right) dt, \quad q > 0,\ r > 0
$$

1. 求解连续时间 Algebraic Riccati Equation，给出最优反馈增益 $k$ 与闭环极点 $\lambda_{\text{cl}}$。
2. 分别讨论 $r \to \infty$（昂贵控制）与 $r \to 0^+$（廉价控制）时，在 $a < 0$（开环稳定）与 $a > 0$（开环不稳定）两种情形下闭环极点的极限位置。

## 2. 审题切入点

- **题干特征**：标量系统 + 无限时域二次型代价 + 极限行为分析，直接调用 [[LQR与Algebraic Riccati Equation]] 中的 CARE 方程求解标量一元二次方程。
- **关键易错点**：一元二次方程有两个根，必须依据 $p > 0$ 的正定性约束舍去负根。

## 3. 完整求解步骤

### Step 1：列出并求解标量 CARE

将 $A = a$，$B = 1$，$Q = q$，$R = r$ 代入 $A^T P + P A - P B R^{-1} B^T P + Q = 0$：

$$
2ap - \frac{p^2}{r} + q = 0 \implies p^2 - 2arp - qr = 0
$$

由求根公式得：

$$
p = ar \pm \sqrt{a^2 r^2 + qr}
$$

由于 $q > 0, r > 0$，有 $\sqrt{a^2 r^2 + qr} > |ar|$。为保证 $p > 0$，唯一合法解为取正号：

$$
p = ar + \sqrt{a^2 r^2 + qr}
$$

### Step 2：求反馈增益与闭环极点

最优反馈增益为：

$$
k = r^{-1} b p = a + \sqrt{a^2 + \frac{q}{r}}
$$

闭环系统方程为 $\dot{x} = (a - k) x$，因此闭环极点为：

$$
\lambda_{\text{cl}} = a - k = -\sqrt{a^2 + \frac{q}{r}}
$$

### Step 3：极端参数极限分析

1. **当 $r \to \infty$（昂贵控制）时**，$\frac{q}{r} \to 0$，故 $\lambda_{\text{cl}} \to -|a|$：
   - 若 $a < 0$（开环稳定），则 $\lambda_{\text{cl}} \to a$，$k \to 0$。控制器不消耗能量，依赖系统自身衰减。
   - 若 $a > 0$（开环不稳定），则 $\lambda_{\text{cl}} \to -a$，$k \to 2a$。控制器将不稳定极点关于虚轴对称映射到左半平面，这是镇定系统所需的最小能量配置。
2. **当 $r \to 0^+$（廉价控制）时**，$\frac{q}{r} \to \infty$，故 $\lambda_{\text{cl}} \to -\infty$，$k \to \infty$。系统以无限大增益强行压制状态偏差。

## 4. 边界检验与易错点

- **正负号检验**：无论 $a$ 正负，闭环极点 $\lambda_{\text{cl}} = -\sqrt{a^2 + q/r}$ 严格小于零，符合 LQR 自动保证闭环渐近稳定的定理。
- **高频丢分点**：在讨论 $r \to \infty$ 时忘记写绝对值，错误地把 $\sqrt{a^2}$ 化简为 $a$，导致 $a > 0$ 情形下得出闭环不稳定的荒谬结论。

## 5. 变形考法

- 若将题干中的 $q > 0$ 改为 $q = 0$（完全不惩罚状态）：当 $a < 0$ 时唯一最优解为 $p = 0, u^* = 0$；当 $a > 0$ 时 $(A, Q^{1/2})$ 不满足 detectability，但若额外要求闭环稳定，极点仍需反射至 $-a$。
