# 03 — Range Proof: Age Check (by me)

Self-rebuilt copy of project 3 of the Noir mastery ladder. **What this proves:**

> *"My private `age` lies inside the public window `[18, 120)` — you still don't know my age, not even my birth year."*

---

## Part of the ZKLAGCE submodule

This repository is a submodule of the **ZKLAGCE** engine (Zero Knowledge Learn And Grow Context Engine):

- ZKLAGCE repo: https://github.com/Akash-Mirza/ZKLAGCE.git
- Notes for this topic live in ZKLAGCE at `notes/topics/03-range-proof-age-check/`
- The AI-built reference copy of this same project: https://github.com/Men6d656e/03-range-proof-age-check.git

---

## The circuit

```noir
fn main(age: Field, min_age: pub Field, max_age_exclusive: pub Field) {
    let a: u64 = age as u64;
    let lo: u64 = min_age as u64;
    let hi: u64 = max_age_exclusive as u64;
    assert(lo <= a);
    assert(a < hi);
}
```

- `age` — private input.
- `min_age`, `max_age_exclusive` — public inputs (policy window).
- `Field` is cast to `u64` before comparison.

## Tests

- `test_adult_passes` — age 25 in [18,120) passes.
- `test_lower_boundary_inclusive` — age 18 passes.
- `test_upper_boundary_inclusive` — age 119 passes.
- `test_below_min_fails` (`#[test(should_fail)]`) — age 17 rejected.
- `test_at_max_fails` (`#[test(should_fail)]`) — age 120 rejected.

## Run it yourself

Toolchain: Noir `1.0.0-beta.26`, Barretenberg `5.2.0`.

```bash
nargo check        # type-check; uses existing Prover.toml
nargo test         # 5 tests
nargo execute      # compile + execute -> target/range_proof_age_check.json + .gz witness
bb prove -b ./target/range_proof_age_check.json -w ./target/range_proof_age_check.gz --write_vk -o target
bb verify -p target/proof -k target/vk -i target/public_inputs   # -> Proof verified successfully
```

Demo inputs in `Prover.toml`:

```
age                = 25   (private)
min_age            = 18   (public)
max_age_exclusive  = 120  (public)
```

## Command -> generated files

| Command | Generates (where) |
|---|---|
| `nargo check` | type-checks; reuses `Prover.toml` (no files) |
| `nargo test` | runs the 5 tests (no files) |
| `nargo execute` | `target/range_proof_age_check.json` (compiled circuit) + `target/range_proof_age_check.gz` (witness) + `target/public_inputs` |
| `bb prove -b ./target/range_proof_age_check.json -w ./target/range_proof_age_check.gz --write_vk -o target` | `target/proof` (proof) + `target/vk` (verification key) + `target/vk_hash` |
| `bb verify -p target/proof -k target/vk -i target/public_inputs` | prints `Proof verified successfully` (no files) |

## Toolchain notes

- This repo is pinned to Noir `v1.0.0-beta.26`.
- Package name must start with a letter (no leading digit).