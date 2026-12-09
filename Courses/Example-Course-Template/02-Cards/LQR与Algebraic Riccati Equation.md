---
type: card
course: "Example-Course-Template"
topic: "专题01"
tags:
  - card
  - optimal-control
  - example
status: reviewed
---

# LQR 与 Algebraic Riccati Equation

> 所属主线导览：[[专题01-从极点配置到二次型最优控制]]
> 前置依赖：线性系统状态空间方程、二次型梯度、Lyapunov stability

## 1. 问题定义与直觉

无限时域 LQR 求解如下最优控制问题：

$$
\min_{u(\cdot)} \int_0^\infty \left( x^T Q x + u^T R u \right) dt, \quad \text{s.t. } \dot{x} = Ax + Bu
$$

其中 $Q = Q^T \succeq 0$，$R = R^T \succ 0$。核心直觉在于：系统是线性的且代价是二次的，因此从任意状态 $x$ 出发的 optimal value function 必然也是 $x$ 的二次型 $V(x) = x^T P x$，其中 $P = P^T \succ 0$。

## 2. 通过 HJB 方程的完整推导

在无限时域定常情形下，Hamilton-Jacobi-Bellman 方程退化为不含显式时间偏导的形式：

$$
0 = \min_{u} \left\{ x^T Q x + u^T R u + \frac{\partial V}{\partial x} (Ax + Bu) \right\}
$$

将二次型假设 $V(x) = x^T P x$ 代入，利用 $\frac{\partial V}{\partial x} = 2 x^T P$，目标函数对 $u$ 展开为：

$$
\mathcal{H}(x, u) = x^T Q x + u^T R u + 2 x^T P A x + 2 x^T P B u
$$

由于 $R \succ 0$，$\mathcal{H}(x, u)$ 是关于 $u$ 的严格凸二次函数，全局极小值由一阶必要条件 $\nabla_u \mathcal{H} = 0$ 唯一给出：

$$
2 R u + 2 B^T P x = 0 \implies u^* = -R^{-1} B^T P x
$$

将 $u^*$ 代回 HJB 方程，并利用标量恒等式 $2 x^T P A x = x^T (A^T P + P A) x$，合并同类项得到：

$$
x^T \left( Q + A^T P + P A - P B R^{-1} B^T P \right) x = 0
$$

由于该式对任意状态 $x \in \mathbb{R}^n$ 恒成立，且括号内矩阵对称，故矩阵本身必为零矩阵，由此得到连续时间 Algebraic Riccati Equation（CARE）：

$$
A^T P + P A - P B R^{-1} B^T P + Q = 0
$$

## 3. 几何与稳定性意义

将最优反馈 $u^* = -Kx$ 代入 $\dot{V}(x)$，可得：

$$
\dot{V}(x) = -x^T (Q + K^T R K) x \le 0
$$

因此 $V(x) = x^T P x$ 天然构成闭环系统的 Lyapunov function。等高面 $x^T P x = c$ 形成一组嵌套椭球，闭环轨迹在任意点处的速度向量均严格指向椭球内部。

## 4. 边界检验与失效情形

- **条件违背 1（$R$ 奇异或非正定）**：$R^{-1}$ 不存在或一阶条件不再对应极小值，控制量可以取无穷大脉冲，最优控制律不存在有限解。
- **条件违背 2（不满足 stabilizability）**：若系统存在不可控的不稳定模态，任何输入都无法使状态收敛，积分代价 $J \to \infty$，CARE 无正定解。
- **条件违背 3（$Q$ 未覆盖不稳定模态，即 $(A, Q^{1/2})$ 不满足 detectability）**：代价函数对某个不稳定方向完全盲视，可能出现 $P$ 半正定且闭环仍不稳定的退化情况。

## 5. 相关链接
- 回到主线：[[专题01-从极点配置到二次型最优控制]]
- 配套计算例题：[[题型01-一维LQR权重极限与闭环极点分析]]
