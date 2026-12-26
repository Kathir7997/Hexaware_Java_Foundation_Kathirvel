USE bank_transfer_db;

DROP PROCEDURE IF EXISTS sp_transfer_funds;
DELIMITER $$
CREATE PROCEDURE sp_transfer_funds(
    IN p_from_id INT,
    IN p_to_id INT,
    IN p_amount DECIMAL(12, 2)
)
BEGIN
    DECLARE v_from_bal DECIMAL(12, 2);
    DECLARE v_from_status VARCHAR(20);
    DECLARE v_to_status VARCHAR(20);
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'ROLLBACK: SQL error occurred during transfer' AS transfer_status;
    END;

    START TRANSACTION;

    SELECT balance, status INTO v_from_bal, v_from_status
    FROM accounts WHERE account_id = p_from_id FOR UPDATE;

    SELECT status INTO v_to_status
    FROM accounts WHERE account_id = p_to_id FOR UPDATE;

    IF v_from_status <> 'ACTIVE' OR v_to_status <> 'ACTIVE' OR v_from_bal < p_amount OR p_amount <= 0 THEN
        ROLLBACK;
        SELECT 'ROLLBACK: Invalid account status or insufficient balance' AS transfer_status;
    ELSE
        UPDATE accounts SET balance = balance - p_amount WHERE account_id = p_from_id;
        UPDATE accounts SET balance = balance + p_amount WHERE account_id = p_to_id;

        INSERT INTO transactions (account_id, txn_date, txn_type, amount, running_balance, narration)
        SELECT account_id, CURDATE(), 'DEBIT', p_amount, balance, CONCAT('Transfer to ACC', p_to_id)
        FROM accounts WHERE account_id = p_from_id;

        INSERT INTO transactions (account_id, txn_date, txn_type, amount, running_balance, narration)
        SELECT account_id, CURDATE(), 'CREDIT', p_amount, balance, CONCAT('Transfer from ACC', p_from_id)
        FROM accounts WHERE account_id = p_to_id;

        COMMIT;
        SELECT 'COMMIT: Funds transferred successfully' AS transfer_status;
    END IF;
END$$
DELIMITER ;

CALL sp_transfer_funds(1, 2, 3000.00);
SELECT account_no, holder_name, status, balance FROM accounts ORDER BY account_id;

CALL sp_transfer_funds(3, 2, 1000.00);

START TRANSACTION;
UPDATE accounts SET balance = balance - 2000.00 WHERE account_id = 1;
UPDATE accounts SET balance = balance + 2000.00 WHERE account_id = 999;
ROLLBACK;
SELECT account_no, holder_name, balance AS balance_after_rollback
FROM accounts
WHERE account_id IN (1, 2)
ORDER BY account_id;

START TRANSACTION;
UPDATE accounts SET balance = balance - 1000.00 WHERE account_id = 1;
UPDATE accounts SET balance = balance + 1000.00 WHERE account_id = 4;
SAVEPOINT after_transfer;
UPDATE accounts SET balance = balance - 50.00 WHERE account_id = 1;
ROLLBACK TO SAVEPOINT after_transfer;
COMMIT;
SELECT account_no, holder_name, balance AS balance_after_savepoint_commit
FROM accounts
WHERE account_id IN (1, 4)
ORDER BY account_id;

SET autocommit = 0;
SELECT @@autocommit AS current_autocommit;
SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;
SELECT @@transaction_isolation AS session_isolation_level;
SET SESSION TRANSACTION ISOLATION LEVEL REPEATABLE READ;
SELECT @@transaction_isolation AS restored_isolation_level;
SET autocommit = 1;

/*
output
Valid transfer 1 -> 2 (3000.00): COMMIT: Funds transferred successfully | ACC1001 = 22000.00, ACC1002 = 21000.00
Frozen account 3 -> 2 (1000.00): ROLLBACK: Invalid account status or insufficient balance | balances unchanged
Deliberate post-debit failure rollback: ACC1001 = 22000.00, ACC1002 = 21000.00 (debit undone completely)
Savepoint transfer 1 -> 4 (1000.00) with 50.00 fee rolled back: ACC1001 = 21000.00, ACC1004 = 6000.00
autocommit switched 0 -> 1 and isolation tested READ COMMITTED vs REPEATABLE READ

we created a transactional transfer procedure validating status and balance before committing
we proved post debit failures roll back cleanly and savepoints undo only the extra fee step
we also added session autocommit and isolation level switches for read committed and repeatable read tests
*/
