WITH stats AS (
  SELECT
    count(*) AS total_rows,
    sum(CASE WHEN reply_to IS NULL THEN 1 ELSE 0 END) AS missing_reply,
    sum(CASE WHEN dkim_sig IS NULL THEN 1 ELSE 0 END) AS missing_dkim
  FROM raw_email_headers
)
SELECT '- reply_to_null_pct=' || round(100.0 * missing_reply / NULLIF(total_rows, 0), 2) AS diff_line
FROM stats;