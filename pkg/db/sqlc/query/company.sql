-- name: CreateCompany :one
INSERT INTO company_test(
    ref_no,
    company_name,
    addresses_id,
    users_id
)VALUES(
    $1,$2,$3,$4
)RETURNING *;