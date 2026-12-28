module

public import JobsP0P
public import JobsP0N
public import JobsP1P
public import JobsP1N
public import JobsP2P
public import JobsP2N
public import JobsP3P
public import JobsP3N
public import JobsP4P
public import JobsP4N
public import JobsP5P
public import JobsP5N
public import JobsP6P
public import JobsP6N
public import JobsP7P
public import JobsP7N
public import JobsP8P
public import JobsP8N
public import JobsP9P
public import JobsP9N
public import JobsP10P
public import JobsP10N
public import JobsM0P
public import JobsM0N
public import JobsM1P
public import JobsM1N
public import JobsM2P
public import JobsM2N
public import JobsM3P
public import JobsM3N
public import JobsM4P
public import JobsM4N
public import JobsM5P
public import JobsM5N
public import JobsM6P
public import JobsM6N
public import JobsM7P
public import JobsM7N
public import JobsM8P
public import JobsM8N
public import JobsM9P
public import JobsM9N
public import JobsM10P
public import JobsM10N

@[expose] public section
namespace FivePairs.ChartData
open ChartSpeed Cover Domain
set_option maxHeartbeats 8000000
set_option maxRecDepth 32768

theorem jobsP : ∀ k < 11, ChartTraversal.uses k ordinary0 = true →
    ∀ pos, Done 16 k (Job.root (roots false) k pos ordinary0) := by
  intro k hk _ pos
  rcases k with _|_|_|_|_|_|_|_|_|_|_|k
  · cases pos
    · exact checkJobP0N
    · exact checkJobP0P
  · cases pos
    · exact checkJobP1N
    · exact checkJobP1P
  · cases pos
    · exact checkJobP2N
    · exact checkJobP2P
  · cases pos
    · exact checkJobP3N
    · exact checkJobP3P
  · cases pos
    · exact checkJobP4N
    · exact checkJobP4P
  · cases pos
    · exact checkJobP5N
    · exact checkJobP5P
  · cases pos
    · exact checkJobP6N
    · exact checkJobP6P
  · cases pos
    · exact checkJobP7N
    · exact checkJobP7P
  · cases pos
    · exact checkJobP8N
    · exact checkJobP8P
  · cases pos
    · exact checkJobP9N
    · exact checkJobP9P
  · cases pos
    · exact checkJobP10N
    · exact checkJobP10P
  · omega

theorem jobsM : ∀ k < 11, ChartTraversal.uses k ordinary1 = true →
    ∀ pos, Done 16 k (Job.root (roots true) k pos ordinary1) := by
  intro k hk _ pos
  rcases k with _|_|_|_|_|_|_|_|_|_|_|k
  · cases pos
    · exact checkJobM0N
    · exact checkJobM0P
  · cases pos
    · exact checkJobM1N
    · exact checkJobM1P
  · cases pos
    · exact checkJobM2N
    · exact checkJobM2P
  · cases pos
    · exact checkJobM3N
    · exact checkJobM3P
  · cases pos
    · exact checkJobM4N
    · exact checkJobM4P
  · cases pos
    · exact checkJobM5N
    · exact checkJobM5P
  · cases pos
    · exact checkJobM6N
    · exact checkJobM6P
  · cases pos
    · exact checkJobM7N
    · exact checkJobM7P
  · cases pos
    · exact checkJobM8N
    · exact checkJobM8P
  · cases pos
    · exact checkJobM9N
    · exact checkJobM9P
  · cases pos
    · exact checkJobM10N
    · exact checkJobM10P
  · omega

theorem ordinary : NormalChecks :=
  normalChecks_of_jobs readyP readyM jobsP jobsM

#print axioms FivePairs.ChartData.ordinary
end FivePairs.ChartData
