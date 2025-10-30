(** Bucket operations for key-value storage *)

(** Bucket handle parameterized by transaction mode *)
type 'mode t

(** Get a value by key.

    The returned value is a zero-copy slice into the database and is only valid during
    the transaction lifetime. Copy with {!Types.bytes_of_value} if you need the value
    to outlive the transaction. *)
val get : 'mode t -> Types.key -> (Types.value option, Error.t) result

(** Put a key-value pair (only in read-write mode).

    The value will be copied into the database. *)
val put : Types.rw t -> Types.key -> Types.value -> (unit, Error.t) result

(** Put a key-value pair from bytes (convenience function) *)
val put_bytes : Types.rw t -> Types.key -> bytes -> (unit, Error.t) result

(** Delete a key (only in read-write mode) *)
val delete : Types.rw t -> Types.key -> (unit, Error.t) result

(** Create or open a nested bucket (only in read-write mode).

    Bucket names are stored as keys. *)
val create_bucket : Types.rw t -> Types.key -> (Types.rw t, Error.t) result

(** Open a nested bucket *)
val bucket : 'mode t -> Types.key -> ('mode t option, Error.t) result

(** Create a cursor for iteration *)
val cursor : 'mode t -> 'mode Cursor.t
