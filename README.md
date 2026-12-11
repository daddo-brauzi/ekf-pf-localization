# EKF & Particle Filter Localization

**Mobile robot localization with an Extended Kalman Filter and a Particle Filter, implemented from scratch in MATLAB (no toolboxes).**

![Ground-truth trajectory](results/trajectory_true.gif)

The goal of this project is not just to make the filters work, but to **understand where and why they fail**. Every algorithm is written from first principles and tested against a simulator that grows more realistic at each milestone: noisy odometry first, then biased odometry, range-bearing sensors with limited range and field of view, different sensor rates, outliers, and filters that do not know the true noise model.

---

## Design principles

- **Ground truth and estimation are strictly separated.** The simulator (`sim/`) generates the true world; the filters only ever see noisy measurements and never read the ground truth.
- **Shared models, separate parameters.** The simulator and the filters use the same motion model code, but with independent noise parameters (`p.sim.alpha` vs `p.filter.alpha`). This makes it possible to study what happens when the filter's model is wrong.
- **Every module is tested.** Each function comes with an automatic test (`tests/`) before it is used by anything else.
- **Reproducible.** All parameters live in a single config file and the random seed is fixed.

---

## Milestone 1 — Simulator and dead reckoning ✅

A differential-drive robot, modeled as a unicycle, follows a closed loop shaped like a rectangle with rounded corners. The ground truth is integrated at 50 Hz.

Motion is described with the **odometry motion model** (Thrun, Burgard & Fox), where each step is decomposed into a rotation, a translation and a second rotation:

$$
u_t = (\delta_{rot1},\ \delta_{trans},\ \delta_{rot2})
$$

Noise enters the **odometry measurement**, not the true motion, as with real wheel encoders. Each component is perturbed with zero-mean Gaussian noise whose variance depends on the motion itself:

$$
\sigma^2_{rot1} = \alpha_1 \delta_{rot1}^2 + \alpha_2 \delta_{trans}^2 \qquad
\sigma^2_{trans} = \alpha_3 \delta_{trans}^2 + \alpha_4 (\delta_{rot1}^2 + \delta_{rot2}^2) \qquad
\sigma^2_{rot2} = \alpha_1 \delta_{rot2}^2 + \alpha_2 \delta_{trans}^2
$$

### The odometry "banana"

![Odometry banana](results/banana_odometry_alpha_std.png)

A single nominal odometry command is applied to the same initial pose 2000 times, each time with a different noise sample. When heading noise dominates, the resulting distribution is not an ellipse but a **curved "banana"**: a Gaussian uncertainty on the heading $\theta$ is mapped through the nonlinear functions $\cos\theta$ and $\sin\theta$.

This is the first concrete limitation of the EKF: it represents the belief with a mean and a covariance only, so it can never capture this shape. The sample mean even falls *inside* the curve, in a region where the robot is unlikely to be. A particle filter represents the same distribution naturally.

---

## Roadmap

- [x] Simulator + dead reckoning
- [ ] EKF with known data association
- [ ] Consistency analysis (NEES/NIS)
- [ ] Particle Filter
- [ ] Stress tests: EKF vs PF (large initial uncertainty, sparse landmarks, model mismatch, outliers, kidnapped robot)
- [ ] Closed-loop LQR trajectory tracking using the estimated state

---

## Repository structure

```
ekf-pf-localization/
├── sim/        Ground-truth world: trajectory simulator, odometry generation
├── utils/      Shared models and helpers: motion model, noise sampling, angle wrapping, config
├── ekf/        Extended Kalman Filter (coming next)
├── pf/         Particle Filter
├── tests/      Automatic tests and visualization scripts
├── results/    Figures and animations shown in this README
└── resources/  MATLAB project metadata
```

---

## Getting started

**Requirements:** MATLAB (no toolboxes required).

1. Clone the repository.
2. Open `ekf-pf-localization.prj` in MATLAB: the project sets up the path automatically.
3. Run all automatic tests:
   ```matlab
   runtests('tests')
   ```
4. Generate the figures:
   ```matlab
   animate_trajectory   % ground-truth animation
   banana               % odometry banana experiment
   ```

---

## References

- S. Thrun, W. Burgard, D. Fox, *Probabilistic Robotics*, MIT Press, 2005.
- C. Stachniss, lectures on mobile robotics and state estimation (University of Bonn).

## License

Released under the [MIT License](LICENSE).
