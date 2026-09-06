CREATE OR REPLACE PROCEDURE sp( para_accuracy_threshold NUMBER, para_emission_factor NUMBER ) IS
CURSOR cur_exp IS
  SELECT "experimentid", "labid" FROM "experiments" ORDER BY "experimentid" FOR UPDATE;
v_expid NUMBER;
v_labid NUMBER;
v_calc_result NUMBER;
v_avg_measure NUMBER;
v_diff_pct NUMBER;
v_quality VARCHAR2(10);
v_energy_total NUMBER;
v_emissions NUMBER;
v_maint_id NUMBER;
v_device_id NUMBER;
v_action_date DATE;
BEGIN
  SELECT NVL(MAX("consumptiondate"), DATE '2023-01-01') INTO v_action_date FROM "energyconsumption";
  OPEN cur_exp;
  LOOP
    FETCH cur_exp INTO v_expid, v_labid;
    EXIT WHEN cur_exp%NOTFOUND;
    SELECT MAX("result") INTO v_calc_result FROM "calculations" WHERE "calculations"."experimentid" = v_expid;-- TODO: assess this experiment's data quality against the given accuracy threshold, update the experiment and calculation records, and handle any required maintenance/emissions follow-up in descending device id order.

  END LOOP;
  CLOSE cur_exp;
END;