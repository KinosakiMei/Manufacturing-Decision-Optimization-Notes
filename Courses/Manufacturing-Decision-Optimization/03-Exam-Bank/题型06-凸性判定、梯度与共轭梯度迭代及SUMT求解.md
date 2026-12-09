---
type: exam
course: "Manufacturing-Decision-Optimization"
topic: "专题06"
source: "第6讲例3、例4；第7讲例6、例8、例10、例4、例5；作业 P254 7.11, P255 7.14, P256 7.22, 7.24"
difficulty: medium
tags:
  - exam-bank
  - nonlinear-programming
  - conjugate-gradient
  - sumt
status: todo
---

# 题型06：凸性判定、梯度与共轭梯度迭代及SUMT求解

> 关联导览：[[专题06-非线性规划：凸分析、无约束迭代与制约函数法]]
> 核心考点卡片：[[凸函数判定与凸规划极值定理]]、[[最速下降法与共轭梯度法]]、[[DFP变尺度法与Hooke-Jeeves模式搜索]]、[[SUMT制约函数法：外点法与内点法]]

本篇汇总第 6、7 讲中第 7 章的全部核心手算例题，覆盖课后作业 P254 题 7.11、P255 题 7.14 与 P256 题 7.22、7.24 的全部解题套路。

---

## 题型 A：函数凹凸性三法证明与凸规划判定（第 6 讲例 3、例 4）

### 1. 例 3：证明 $f(X) = -x_1^2 - x_2^2$ 为凹函数
- **定义法**：对 $f_1(x_1) = -x_1^2$，验证 $-\bigl(\alpha a_1 + (1-\alpha) a_2\bigr)^2 - \bigl(-\alpha a_1^2 - (1-\alpha) a_2^2\bigr) = \alpha(1-\alpha)(a_1 - a_2)^2 \ge 0$，故 $-x_1^2$ 为凹函数；同理 $-x_2^2$ 为凹函数，凹函数之和仍为凹函数。
- **一阶条件（定理 3）**：$\nabla f(X) = (-2x_1, -2x_2)^T$。验证 $f(X^{(2)}) - \bigl[f(X^{(1)}) + \nabla f(X^{(1)})^T(X^{(2)} - X^{(1)})\bigr] = -(x_1^{(2)} - x_1^{(1)})^2 - (x_2^{(2)} - x_2^{(1)})^2 \le 0$，切平面恒在图像上方，故为凹函数。
- **二阶条件（定理 4，手算最快）**：$H(X) = \begin{pmatrix} -2 & 0 \\ 0 & -2 \end{pmatrix}$，顺序主子式 $\Delta_1 = -2 < 0,\ \Delta_2 = 4 > 0$，处处负定，故为严格凹函数。

### 2. 例 4：判定下述问题是否为凸规划
$\min f(X) = x_1^2 + x_2^2 - 4x_1 + 4$，s.t. $g_1(X) = -x_1 + x_2 - 2 \ge 0$，$g_2(X) = -x_1^2 + x_2 - 1 \ge 0$，$x_1, x_2 \ge 0$。
- $H_f = \begin{pmatrix} 2 & 0 \\ 0 & 2 \end{pmatrix}$ 正定 $\implies f(X)$ 严格凸。
- $g_1$ 与非负约束为线性函数（既凸又凹）；$H_{g_2} = \begin{pmatrix} -2 & 0 \\ 0 & 0 \end{pmatrix}$ 特征值为 $-2, 0$ 处处半负定 $\implies g_2$ 为凹函数。
- 结论：目标凸、所有 $\ge 0$ 约束函数凹，确为凸规划，具有唯一全局最优解。

---

## 题型 B：梯度法与共轭梯度法手算（第 7 讲例 6、例 8）

### 1. 例 6：steepest descent 同心圆一步收敛
求 $f(X) = (x_1 - 1)^2 + (x_2 - 1)^2$ 的极小点，取 $X^{(0)} = (0, 0)^T$：
- $\nabla f(X) = (2(x_1-1),\ 2(x_2-1))^T$，$\nabla f(X^{(0)}) = (-2, -2)^T$，$H = \begin{pmatrix} 2 & 0 \\ 0 & 2 \end{pmatrix}$。
- 最佳步长 $\lambda_0 = \frac{(-2,-2)(-2,-2)^T}{(-2,-2) H (-2,-2)^T} = \frac{8}{16} = \frac{1}{2}$。
- $X^{(1)} = (0,0)^T - \frac{1}{2}(-2,-2)^T = (1, 1)^T$，此时 $\nabla f(X^{(1)}) = (0, 0)^T$，一步终止。

### 2. 例 8：conjugate gradient method（FR）两步精确求二次函数极小点
求 $\min f(X) = \frac{3}{2} x_1^2 + \frac{1}{2} x_2^2 - x_1 x_2 - 2x_1$，初点 $X^{(0)} = (-2, 4)^T$。
1. 整理为 $\frac{1}{2} X^T A X + B^T X$，得 $A = \begin{pmatrix} 3 & -1 \\ -1 & 1 \end{pmatrix}$，$\nabla f(X) = (3x_1 - x_2 - 2,\ x_2 - x_1)^T$。
2. **$k = 0$**：
   - $\nabla f(X^{(0)}) = (-12, 6)^T$，$P^{(0)} = -\nabla f(X^{(0)}) = (12, -6)^T$。
   - $\lambda_0 = -\frac{(-12, 6)(12, -6)^T}{(12, -6)\begin{pmatrix}3 & -1\\ -1 & 1\end{pmatrix}(12, -6)^T} = \frac{180}{612} = \frac{5}{17}$。
   - $X^{(1)} = (-2, 4)^T + \frac{5}{17}(12, -6)^T = \left(\frac{26}{17},\ \frac{38}{17}\right)^T$。
3. **$k = 1$**：
   - $\nabla f(X^{(1)}) = \left(\frac{6}{17},\ \frac{12}{17}\right)^T$（验证正交性：$\nabla f(X^{(1)})^T P^{(0)} = \frac{72 - 72}{17} = 0$）。
   - $\beta_0 = \frac{\|\nabla f(X^{(1)})\|^2}{\|\nabla f(X^{(0)})\|^2} = \frac{180/289}{180} = \frac{1}{289}$。
   - $P^{(1)} = -\nabla f(X^{(1)}) + \beta_0 P^{(0)} = \left(-\frac{90}{289},\ -\frac{210}{289}\right)^T$（验证共轭性：$P^{(1)T} A P^{(0)} = 0$）。
   - $\lambda_1 = -\frac{\nabla f(X^{(1)})^T P^{(1)}}{P^{(1)T} A P^{(1)}} = \frac{17}{10}$。
   - $X^{(2)} = \left(\frac{26}{17}, \frac{38}{17}\right)^T + \frac{17}{10}\left(-\frac{90}{289}, -\frac{210}{289}\right)^T = (1, 1)^T$。
   - 验算 $\nabla f(1, 1) = (0, 0)^T$，恰好 2 步精确收敛。

### 3. 例 10：DFP 变尺度法两步求解要点
$\min f(X) = 4(x_1 - 5)^2 + (x_2 - 6)^2$，$X^{(0)} = (8, 9)^T,\ \bar{H}^{(0)} = I$：
- 第 1 步沿负梯度 $\nabla f(X^{(0)}) = (24, 6)^T$ 做一维搜索得 $\lambda_0 = 17/130$，$X^{(1)} \approx (4.862, 8.215)^T$。
- 计算 $\Delta X^{(0)} = (-3.138, -0.785)^T$ 与 $\Delta G^{(0)} = (-25.108, -1.569)^T$，代入 DFP 秩二校正公式得 $\bar{H}^{(1)} \approx \begin{pmatrix} 0.1270 & -0.0315 \\ -0.0315 & 1.0038 \end{pmatrix}$。
- 第 2 步沿 $P^{(1)} = -\bar{H}^{(1)} \nabla f(X^{(1)})$ 线搜索得 $\lambda_1 \approx 0.4942$，精确到达 $X^{(2)} = (5, 6)^T$。

---

## 题型 C：SUMT 外点法与内点法解析求解（第 7 讲例 4、例 5）

### 1. 例 4：外点法（惩罚函数）
求解 $\min f(X) = x_1 + x_2$，s.t. $g_1(X) = -x_1^2 + x_2 \ge 0,\ g_2(X) = x_1 \ge 0$。
1. 构造外点罚函数：$P(X, M) = x_1 + x_2 + M\bigl[\min(0, -x_1^2 + x_2)\bigr]^2 + M\bigl[\min(0, x_1)\bigr]^2$。
2. 在两条约束均违背的外部区域（$-x_1^2 + x_2 < 0,\ x_1 < 0$）令一阶偏导为零：
   $$
   \begin{cases}
   \frac{\partial P}{\partial x_2} = 1 + 2M(-x_1^2 + x_2) = 0 \implies -x_1^2 + x_2 = -\frac{1}{2M} \\
   \frac{\partial P}{\partial x_1} = 1 + 2M(-x_1^2 + x_2)(-2x_1) + 2Mx_1 = 1 + 2(1+M)x_1 = 0
   \end{cases}
   $$
3. 解出解析轨迹：
   $$
   X(M) = \left( -\frac{1}{2(1+M)},\; \frac{1}{4(1+M)^2} - \frac{1}{2M} \right)^T
   $$
   检验：$x_1(M) < 0$ 且 $-x_1^2 + x_2 = -\frac{1}{2M} < 0$ 确位于外部区域。当 $M \to +\infty$ 时，$X(M) \to (0, 0)^T$，即原问题最优解。

### 2. 例 5：内点法（倒数障碍函数）
求解 $\min f(X) = \frac{1}{3}(x_1 + 1)^3 + x_2$，s.t. $g_1(X) = x_1 - 1 \ge 0,\ g_2(X) = x_2 \ge 0$。
1. 构造倒数型障碍函数（在严格内点域 $x_1 > 1,\ x_2 > 0$ 内）：
   $$
   P(X, r) = \frac{1}{3}(x_1 + 1)^3 + x_2 + \frac{r}{x_1 - 1} + \frac{r}{x_2}
   $$
2. 令梯度为零：
   $$
   \begin{cases}
   \frac{\partial P}{\partial x_1} = (x_1 + 1)^2 - \frac{r}{(x_1 - 1)^2} = 0 \implies (x_1 + 1)(x_1 - 1) = \sqrt{r} \implies x_1(r) = \sqrt{1 + \sqrt{r}} \\
   \frac{\partial P}{\partial x_2} = 1 - \frac{r}{x_2^2} = 0 \implies x_2(r) = \sqrt{r}
   \end{cases}
   $$
   （取正根以维持 $x_1 > 1,\ x_2 > 0$ 严格在可行域内）。
3. 令 $r \to 0^+$，得 $\lim_{r \to 0^+} X(r) = (1, 0)^T$，为原问题最优解。

---

## 课后作业对照
- **P254 题 7.11**：极值条件与凸函数/凸规划判定（对照题型 A）。
- **P255 题 7.14**：steepest descent 与 conjugate gradient method 迭代计算，每步可通过 $\nabla f(X^{(k+1)})^T P^{(k)} = 0$ 实时验算步长 $\lambda_k$ 是否算错（对照题型 B）。
- **P256 题 7.22、7.24**：SUMT 外点法与内点法解析极限求解，务必检验解出的 $X(M)$ 位于外部区域、$X(r)$ 位于严格内部区域（对照题型 C）。
