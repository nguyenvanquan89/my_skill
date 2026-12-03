# Rule: Requirements Quality

Priority: required  
Applies to: Specify stage (all profiles)

1. Do not leave Specify until every AC is measurable and has a verification method.
2. Critical paths must list applicable case classes (normal/abnormal/edge/error flow/exception) or N/A with reason.
3. Security/privacy expectations for touched inputs/outputs must be stated (or explicit N/A).
4. Do not encode solution bias as a requirement unless it is a true constraint.
5. Open questions need owners; blocking questions are resolved or explicitly deferred before G1 passes.
6. Maintain/hotfix specs must include blast-radius hypotheses before design starts.
