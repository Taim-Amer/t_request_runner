## 1.0.0

* **Initial Release**: Officially published `t_request_runner` to Pub.dev.
* **Sealed DataState**: Integrated Dart 3 sealed class structure (`DataSuccess` and `DataFailed`) for type-safe remote API responses.
* **Embedded Emission System**: Added `RequestStatus` lifecycle handling to eliminate repetitive `update()` cycles and loading/error boilerplate in GetX controllers.
* **Premium Optimistic UI Hooks**: Built-in native support for advanced optimistic updates (`onOptimistic`, `onRevert`, `onCommit`) with automated rollback mechanism on failure.
* **Modular Structure**: Split the package into clean, maintainable files underneath `src/` with a unified export gateway.