# Delivery after approval

Show the exact stored draft or social pack and its draft version ID in chat. Wait for the owner's own words identifying that version. A reply about a different version or another agent's approval does not count.

1. For the current reviewable version, call `draftly_approve(version_id, owner_phrase)` with the owner's exact words. If it fails, stop and show the current version before asking again.
2. Return the approved text verbatim. Record local handback with `draftly_hand_back(version_id)`. The database retains the exact approval and its target version.
3. Remote delivery is a future connector feature. A confirmed remote draft belongs to `remote_draft`. Only a verified live publication belongs to `published`. This local writer has neither transition.

Do not use the Content Crew publisher or an external destination in this version.
