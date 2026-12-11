# Swift Concurrency
> async/await、actor、Sendable 的语义和常见坑。

## actor
- actor 的方法在 await 处可能重入，await 前后读到的状态可能不同。（2026-10-12，查证：SE-0306 Actor reentrancy）
