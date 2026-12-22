/-!
# PES: packed external sort join for three-rise bounds (T0002 prototype, computation only)

All heavy work is done by GMP-backed kernel operations on large natural numbers.
Slot layout (S bits): [guard | value (w) | tag (TB)], tag = k <<< JB ||| (j + w).
-/
namespace PES

/-- `Σ_{i<m} 2^(f i)` -/
def onesP (f m : Nat) : Nat := Nat.div (Nat.sub (Nat.pow 2 (Nat.mul f m)) 1) (Nat.sub (Nat.pow 2 f) 1)

/-- `Σ_{i<n} i 2^(S i)` -/
def rampP (S n : Nat) : Nat :=
  Nat.div (Nat.add (Nat.sub (Nat.mul (Nat.sub n 1) (Nat.pow 2 (Nat.mul S (Nat.add n 1))))
      (Nat.mul n (Nat.pow 2 (Nat.mul S n)))) (Nat.pow 2 S))
    (Nat.mul (Nat.sub (Nat.pow 2 S) 1) (Nat.sub (Nat.pow 2 S) 1))

/-- one round of the bit spread: bits t with bit r of t set move up by 2^r (S-1) -/
def spreadRound (S m x r : Nat) : Nat :=
  (fun h => Nat.lor (Nat.xor x h) (Nat.shiftLeft h (Nat.mul (Nat.pow 2 r) (Nat.sub S 1))))
    (Nat.land x (Nat.mul (Nat.sub (Nat.pow 2 (Nat.pow 2 (Nat.add r 1))) (Nat.pow 2 (Nat.pow 2 r)))
      (onesP (Nat.mul (Nat.pow 2 (Nat.add r 1)) S) (Nat.add (Nat.div m (Nat.pow 2 (Nat.add r 1))) 1))))

def spreadL (S m : Nat) : Nat → Nat → Nat
  | 0, x => x
  | r + 1, x => spreadL S m r (spreadRound S m x r)

/-- number of rounds: smallest R with 2^R ≥ m -/
def nRounds : Nat → Nat → Nat
  | 0, _ => 0
  | f + 1, m => cond (Nat.ble m 1) 0 (Nat.add (nRounds f (Nat.div (Nat.add m 1) 2)) 1)

def spreadP (S m x : Nat) : Nat := spreadL S m (nRounds 64 m) (Nat.mod x (Nat.pow 2 m))

/-- slot i (i < n) = bits [i - w, i) of c, i.e. the w-bit window of c at position i - w -/
def windowsP (S w c n : Nat) : Nat :=
  Nat.mod (Nat.shiftRight (Nat.mul (spreadP S (Nat.sub (Nat.add n w) 1)
      (Nat.shiftLeft c w)) (onesP (Nat.sub S 1) w)) (Nat.mul (Nat.sub w 1) (Nat.sub S 1)))
    (Nat.pow 2 (Nat.mul n S))

/-- lowest set bit of y (y > 0), by a bounded loop -/
def lowScan : Nat → Nat → Nat → Nat
  | 0, _, s => s
  | f + 1, y, s => cond (Nat.beq (Nat.land y 1) 1) s (lowScan f (Nat.shiftRight y 1) (Nat.add s 1))

def hiOf (N W k c : Nat) : Nat :=
  Nat.add (Nat.add (Nat.sub N k) (lowScan W (Nat.shiftRight c (Nat.sub N k)) 0)) 1

/-- packed entries of k (reference slot removed; only queries when k = 1) -/
def blockP (N w JB TB S k c hi : Nat) : Nat :=
  (fun A n O r0 =>
    (fun X => cond (Nat.beq k 1) (Nat.shiftRight X (Nat.mul (Nat.add r0 1) S))
        (Nat.lor (Nat.mod X (Nat.pow 2 (Nat.mul r0 S)))
          (Nat.shiftLeft (Nat.shiftRight X (Nat.mul (Nat.add r0 1) S)) (Nat.mul r0 S))))
      (Nat.lor (Nat.shiftLeft (Nat.land (Nat.add (windowsP S w c n)
            (Nat.mul (Nat.sub (Nat.pow 2 w) (Nat.mod (Nat.shiftRight c (Nat.sub A 1)) (Nat.pow 2 w))) O))
            (Nat.mul (Nat.sub (Nat.pow 2 w) 1) O)) TB)
        (Nat.add (Nat.mul (Nat.shiftLeft k JB) O) (rampP S n))))
    (Nat.sub N k) (Nat.add (Nat.add (Nat.sub N k) (Nat.sub hi 1)) w)
    (onesP S (Nat.add (Nat.add (Nat.sub N k) (Nat.sub hi 1)) w)) (Nat.add (Nat.sub (Nat.sub N k) 1) w)

def countOf (N w k hi : Nat) : Nat :=
  cond (Nat.beq k 1) (Nat.sub hi 1) (Nat.add (Nat.add (Nat.sub N k) (Nat.sub hi 2)) w)

/-- concatenation of the blocks k, k+1, …, k+cnt-1 (starting with c = c_k), as (array, count) -/
def chunkL (N w W JB TB S i3 : Nat) : Nat → Nat → Nat → Nat → Nat → Nat × Nat
  | 0, _, _, X, off => (X, off)
  | f + 1, k, c, X, off =>
    (fun hi => chunkL N w W JB TB S i3 f (Nat.add k 1) (Nat.mod (Nat.mul c i3) (Nat.pow 2 W))
        (Nat.lor X (Nat.shiftLeft (blockP N w JB TB S k c hi) (Nat.mul off S)))
        (Nat.add off (countOf N w k hi)))
      (hiOf N W k c)

/-- guard bits (top bit of each slot) -/
def guards (S n : Nat) : Nat := Nat.mul (Nat.pow 2 (Nat.sub S 1)) (onesP S n)

/-- slots whose index has bit j = 0 (full slots), n slots -/
def mlo (S n j : Nat) : Nat :=
  Nat.mod (Nat.mul (onesP (Nat.mul S (Nat.pow 2 (Nat.add j 1))) (Nat.add (Nat.div n (Nat.pow 2 (Nat.add j 1))) 1))
    (Nat.sub (Nat.pow 2 (Nat.mul S (Nat.pow 2 j))) 1)) (Nat.pow 2 (Nat.mul S n))

def descMask (S n k : Nat) : Nat :=
  Nat.land (Nat.xor (Nat.sub (Nat.pow 2 (Nat.mul S n)) 1) (mlo S n (Nat.add k 1))) (guards S n)

/-- compare-exchange at distance 2^j; Ml = lo-slot mask, Hl = lo guards, Dd = descending lo guards -/
def cx (S j X Ml Hl Dd : Nat) : Nat :=
  (fun A Bv =>
    (fun T => Nat.lor (Nat.xor A T) (Nat.shiftLeft (Nat.xor Bv T) (Nat.mul S (Nat.pow 2 j))))
      (Nat.land (Nat.xor A Bv)
        (Nat.mul (Nat.shiftRight
          (Nat.land (Nat.xor (Nat.xor Hl (Nat.land (Nat.sub (Nat.lor Bv Hl) A) Hl)) Dd) Hl) (Nat.sub S 1))
          (Nat.sub (Nat.pow 2 S) 1))))
    (Nat.land X Ml) (Nat.land (Nat.shiftRight X (Nat.mul S (Nat.pow 2 j))) Ml)

def jloop (S n k X : Nat) : Nat → Nat
  | 0 => X
  | m + 1 => jloop S n k
      (cx S m X (mlo S n m) (Nat.land (guards S n) (mlo S n m)) (Nat.land (descMask S n k) (mlo S n m))) m

/-- bitonic sort of n = 2^d slots -/
def sortP (S n X : Nat) : Nat → Nat
  | 0 => X
  | k + 1 => jloop S n k (sortP S n X k) (k + 1)

/-- slot i ≤ slot i+1 for all i < n-1 -/
def sortedP (S n X : Nat) : Bool :=
  Nat.beq (Nat.land (Nat.sub (Nat.lor (Nat.shiftRight X S) (guards S (Nat.sub n 1)))
      (Nat.land X (Nat.sub (Nat.pow 2 (Nat.mul S (Nat.sub n 1))) 1))) (guards S (Nat.sub n 1)))
    (guards S (Nat.sub n 1))

/-- all slots of X (n slots) lie in [lo, hi) -/
def rangeP (S n X lo hi : Nat) : Bool :=
  Nat.beq (Nat.land (Nat.sub (Nat.lor X (guards S n)) (Nat.mul lo (onesP S n))) (guards S n)) (guards S n) &&
  Nat.beq (Nat.land (Nat.sub (Nat.lor (Nat.mul (Nat.sub hi 1) (onesP S n)) (guards S n)) X) (guards S n)) (guards S n)

/-- concatenation of certificate pieces with slot counts; checks each piece fits and its range -/
def concatC (S sh : Nat) : List Nat → List Nat → Nat → Nat × Bool
  | p :: ps, n :: ns, r =>
    (fun rest => (Nat.lor p (Nat.shiftLeft rest.1 (Nat.mul n S)),
        Nat.blt p (Nat.pow 2 (Nat.mul n S)) &&
        rangeP S n p (Nat.shiftLeft r sh) (Nat.shiftLeft (Nat.add r 1) sh) && rest.2))
      (concatC S sh ps ns (Nat.add r 1))
  | _, _, _ => (0, true)

def sumL : List Nat → Nat
  | [] => 0
  | n :: ns => Nat.add n (sumL ns)

/-- pass 1 for one chunk: blocks k ∈ [ka, ka+cnt), padded to 2^d slots -/
def pass1 (N w W JB TB S i3 d sh ka cnt c : Nat) (ps ns : List Nat) : Bool :=
  (fun ch =>
    (fun Xs cc =>
      Nat.beq (Nat.mod (Nat.mul (Nat.pow 3 ka) c) (Nat.pow 2 W)) 1 &&
      Nat.ble ch.2 (Nat.pow 2 d) && Nat.beq (sumL ns) ch.2 && sortedP S (Nat.pow 2 d) Xs &&
      cc.2 && Nat.beq (Nat.mod Xs (Nat.pow 2 (Nat.mul ch.2 S))) cc.1)
    (sortP S (Nat.pow 2 d)
      (Nat.lor ch.1 (Nat.shiftLeft (Nat.mul (Nat.sub (Nat.pow 2 (Nat.sub S 1)) 1)
        (onesP S (Nat.sub (Nat.pow 2 d) ch.2))) (Nat.mul ch.2 S))) d)
    (concatC S sh ps ns 0))
  (chunkL N w W JB TB S i3 cnt ka c 0 0)

end PES
