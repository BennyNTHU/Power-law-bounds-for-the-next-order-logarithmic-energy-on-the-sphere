import PerBoxGainProof.Enclosures.Cells.TrialCells_S00
import PerBoxGainProof.Enclosures.Cells.TrialCells_S01
import PerBoxGainProof.Enclosures.Cells.TrialCells_S02
import PerBoxGainProof.Enclosures.Cells.TrialCells_S03
import PerBoxGainProof.Enclosures.Cells.TrialCells_S04
import PerBoxGainProof.Enclosures.Cells.TrialCells_S05
import PerBoxGainProof.Enclosures.Cells.TrialCells_S06
import PerBoxGainProof.Enclosures.Cells.TrialCells_S07
import PerBoxGainProof.Enclosures.Cells.TrialCells_S08
import PerBoxGainProof.Enclosures.Cells.TrialCells_S09
import PerBoxGainProof.Enclosures.Cells.TrialCells_S10
import PerBoxGainProof.Enclosures.Cells.TrialCells_S11

namespace Trial.Cells
open Smale7.Fast.Profile.ProfileJets
def cache : List CertifiedCell := S00.cache ++ S01.cache ++ S02.cache ++ S03.cache ++ S04.cache ++ S05.cache ++ S06.cache ++ S07.cache ++ S08.cache ++ S09.cache ++ S10.cache ++ S11.cache
end Trial.Cells
