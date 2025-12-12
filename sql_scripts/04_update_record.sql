-- ============================================
-- (D) UPDATE A RECORD
-- ============================================

-- Update a calculation result
UPDATE calculations
SET result = 6
WHERE id = 1;  -- Updates the first calculation record

-- Verify the update
SELECT * FROM calculations WHERE id = 1;
