(** Core types for Lithos *)

type ro

type rw

type page_id = int64

type metadata =
  { version : int
  ; page_size : int
  ; root_bucket : page_id option
  }

type txn_state =
  | Active
  | Committed
  | Rolled_back
