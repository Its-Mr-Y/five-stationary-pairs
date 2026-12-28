module

public import FourFaces
public import SignsF2N0
public import SignsF2N32
public import SignsF2N64
public import SignsF2N96
public import SignsF2N128
public import SignsF2N160
public import SignsF2N192
public import SignsF2N224
public import SignsF2N256
public import SignsF2N288
public import SignsF2N320
public import SignsF2N352
public import SignsF2N384
public import SignsF2N416
public import SignsF2N448
public import SignsF2N480
public import SignsF2N512
public import SignsF2N544
public import SignsF2N576
public import SignsF2N608
public import SignsF2N640
public import SignsF2N672
public import SignsF2N704
public import SignsF2N736
public import SignsF2N768
public import SignsF2N800
public import SignsF2N832
public import SignsF2N864
public import SignsF2N896
public import SignsF2N928
public import SignsF2N960
public import SignsF2N992
public import SignsF2N1024
public import SignsF2N1056
public import SignsF2N1088
public import SignsF2N1120
public import SignsF2N1152
public import SignsF2N1184
public import SignsF2N1216
public import SignsF2N1248
public import SignsF6N0
public import SignsF6N32
public import SignsF6N64
public import SignsF6N96
public import SignsF6N128
public import SignsF6N160
public import SignsF6N192
public import SignsF6N224
public import SignsF6N256
public import SignsF6N288
public import SignsF6N320
public import SignsF6N352
public import SignsF6N384
public import SignsF6N416
public import SignsF6N448
public import SignsF6N480
public import SignsF6N512
public import SignsF6N544
public import SignsF6N576
public import SignsF6N608
public import SignsF6N640
public import SignsF6N672
public import SignsF6N704
public import SignsF6N736
public import SignsF6N768
public import SignsF6N800
public import SignsF6N832

/-! Every slope on the four unrestricted rescaled faces is checked.
On the E = 1 faces only boxes disjoint from Needed may be omitted.
Both E = −1 faces were proved directly in CornerEval. -/
@[expose] public section
namespace FivePairs.Reachable
open Cover Domain
set_option maxRecDepth 65536
set_option maxHeartbeats 16000000

theorem done2 : Done (-1) corner2 0 1266 :=
  (Done.join
    (Done.join
      (Done.join
        (Done.join
          (Done.join
            SignsF2N0
            SignsF2N32)
          (Done.join
            SignsF2N64
            (Done.join
              SignsF2N96
              SignsF2N128)))
        (Done.join
          (Done.join
            SignsF2N160
            SignsF2N192)
          (Done.join
            SignsF2N224
            (Done.join
              SignsF2N256
              SignsF2N288))))
      (Done.join
        (Done.join
          (Done.join
            SignsF2N320
            SignsF2N352)
          (Done.join
            SignsF2N384
            (Done.join
              SignsF2N416
              SignsF2N448)))
        (Done.join
          (Done.join
            SignsF2N480
            SignsF2N512)
          (Done.join
            SignsF2N544
            (Done.join
              SignsF2N576
              SignsF2N608)))))
    (Done.join
      (Done.join
        (Done.join
          (Done.join
            SignsF2N640
            SignsF2N672)
          (Done.join
            SignsF2N704
            (Done.join
              SignsF2N736
              SignsF2N768)))
        (Done.join
          (Done.join
            SignsF2N800
            SignsF2N832)
          (Done.join
            SignsF2N864
            (Done.join
              SignsF2N896
              SignsF2N928))))
      (Done.join
        (Done.join
          (Done.join
            SignsF2N960
            SignsF2N992)
          (Done.join
            SignsF2N1024
            (Done.join
              SignsF2N1056
              SignsF2N1088)))
        (Done.join
          (Done.join
            SignsF2N1120
            SignsF2N1152)
          (Done.join
            SignsF2N1184
            (Done.join
              SignsF2N1216
              SignsF2N1248))))))

theorem done6 : Done 1 corner6 0 844 :=
  (Done.join
    (Done.join
      (Done.join
        (Done.join
          SignsF6N0
          (Done.join
            SignsF6N32
            SignsF6N64))
        (Done.join
          SignsF6N96
          (Done.join
            SignsF6N128
            SignsF6N160)))
      (Done.join
        (Done.join
          SignsF6N192
          (Done.join
            SignsF6N224
            SignsF6N256))
        (Done.join
          (Done.join
            SignsF6N288
            SignsF6N320)
          (Done.join
            SignsF6N352
            SignsF6N384))))
    (Done.join
      (Done.join
        (Done.join
          SignsF6N416
          (Done.join
            SignsF6N448
            SignsF6N480))
        (Done.join
          (Done.join
            SignsF6N512
            SignsF6N544)
          (Done.join
            SignsF6N576
            SignsF6N608)))
      (Done.join
        (Done.join
          SignsF6N640
          (Done.join
            SignsF6N672
            SignsF6N704))
        (Done.join
          (Done.join
            SignsF6N736
            SignsF6N768)
          (Done.join
            SignsF6N800
            SignsF6N832)))))

theorem rescaled : Faces :=
  allFaces CornerBatches.verified5 done2 done6

theorem five_of_ordinary (ordinary : NormalChecks) :
    AllLengths 5 ∧ GeometricBound 5 := upper ordinary rescaled

#print axioms FivePairs.Reachable.rescaled
#print axioms FivePairs.Reachable.five_of_ordinary
end FivePairs.Reachable
