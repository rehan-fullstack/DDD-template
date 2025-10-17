-- name: CreateCountrySettings :exec
INSERT INTO countries (
    country,
    country_ar,
    flag,
    created_at, 
    updated_at,
    alpha2_code,
    alpha3_code,
    country_code, 
    name, 
    status, 
    updated_by
)VALUES (
    $1, $2, $3, $4, $5, $6,$7,$8,$9,$10,$11 
);

-- name: CountryIsExist :one
SELECT EXISTS(SELECT 1 FROM countries WHERE id = $1)::boolean;