-- ============================================
-- (E) DELETE A RECORD
-- ============================================

-- Delete a calculation record
DELETE FROM calculations
WHERE id = 2;  -- Deletes the second calculation record

-- Verify the deletion
SELECT * FROM calculations;
