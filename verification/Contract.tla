---- MODULE Contract ----
\* sync: d5d5aa77327d7dd28d914790b0e83fed18d0a6ea
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@d5d5aa7
\* anchor accepted: verification/model.k:5@d5d5aa7
\* anchor post: verification/model.k:5@d5d5aa7
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {1,2,3}
Observed == {1,2,3}
PostOK == {1,2,3,4,5,6,7,8}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@d5d5aa7
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
