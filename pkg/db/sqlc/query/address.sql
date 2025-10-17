-- name: CreateAddress :one
INSERT INTO addresses(
    countries_id,
    states_id
)VALUES(
    $1,$2
)RETURNING *;