# Fakes

In-memory implementations of every shared interface (INTEGRATION_GUIDE §3).
They let feature threads build screens before the real implementations land.

Rules:
- Fakes start **empty**; they never invent prayer times, sounds or alerts.
  Tests and previews seed them explicitly.
- They are wired as the default providers only until the real
  implementation exists. At integration (PM-03) every provider points to the
  real implementation and fakes are used only from tests.
- Nothing here is used on the real scheduling path (NFR-10).
