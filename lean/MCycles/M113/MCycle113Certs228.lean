import MCycles.M113.MCycle113Shapes
import Collatz.MCycleGrid111
import MCycles.Grid3_113Def

/-!
# Certificates of the listed shapes of `data113`, chunks 908..911
-/

set_option Elab.async false
set_option maxRecDepth 400000

namespace Collatz

theorem certs113_908 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_908 = true := by
  decide +kernel

theorem certs113_909 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_909 = true := by
  decide +kernel

theorem certs113_910 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_910 = true := by
  decide +kernel

theorem certs113_911 : certsOK3D 113 20 grid111 grid3_113 data113.certs shapes113_911 = true := by
  decide +kernel

end Collatz
