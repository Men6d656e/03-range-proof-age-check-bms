fn main(age: Field, min_age: pub Field, max_age_exclusive: pub Field) {
    let a: u64 = age as u64;
    let lo: u64 = min_age as u64;
    let hi: u64 = max_age_exclusive as u64;
    assert(lo <= a);
    assert(a < hi);
}

#[test]
fn test_adult_passes() {
    main(25, 18, 120);
}

#[test]
fn test_lower_boundary_inclusive() {
    main(18, 18, 120);
}

#[test]
fn test_upper_boundary_inclusive() {
    main(119, 18, 120);
}

#[test(should_fail)]
fn test_below_min_fails() {
    main(17, 18, 120);
}

#[test(should_fail)]
fn test_at_max_fails() {
    main(120, 18, 120);
}
