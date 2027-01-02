/*
===============================================================================
Stored Procedure: Load Bronze Layer (Source Systems -> Bronze)
===============================================================================
Description:
    This stored procedure loads raw data from CRM and ERP source CSV files
    into the Bronze schema of the DataWarehouse database.

    It performs the following operations:
    - Truncates existing Bronze tables before loading data.
    - Uses BULK INSERT to import data from source CSV files.
    - Implements a full-load (Truncate and Load) strategy.
    - Tracks the execution time of individual table loads and the entire batch.
    - Implements error handling using TRY...CATCH.
    - Displays execution progress and error messages.

Parameters:
    None

Usage:
    EXEC bronze.load_bronze;

WARNING:
    Executing this procedure removes all existing records from the Bronze
    tables before loading new data.
===============================================================================
*/



CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN

	DECLARE @start_time DATETIME, @end_time DATETIME, @batch_start_time DATETIME, @batch_end_time DATETIME;
	BEGIN TRY
		SET @batch_start_time = GETDATE();
		PRINT '===================================================';
		PRINT 'Loading Bronze Layer';
		PRINT '===================================================';

		PRINT'-----------------------------------------------------';
		PRINT'Loading CRM Tables';
		PRINT'-----------------------------------------------------';

		SET @start_time = GETDATE();
		PRINT'>> TRUNCATE TABLE bronze.crm_cust_info';
		TRUNCATE TABLE bronze.crm_cust_info;

		PRINT'INSERTING DATA INTO: bronze.crm_cust_info';
		BULK INSERT bronze.crm_cust_info FROM 'C:\Users\Lenovo\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
		WITH  (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT'>> Load Duration: ' + CAST (DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds ';
		PRINT'-----------------------------------------------------------'

		SET @start_time = GETDATE();
		PRINT'>> TRUNCATE TABLE bronze.crm_prd_info';
		TRUNCATE TABLE bronze.crm_prd_info;


		PRINT'INSERTING DATA INTO: bronze.crm_prd_info';
		BULK INSERT bronze.crm_prd_info FROM 'C:\Users\Lenovo\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
		WITH  (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT'>> Load Duration: ' + CAST (DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + 'seconds';
		PRINT'-----------------------------------------------------------'


		SET @start_time = GETDATE();
		PRINT'>> TRUNCATE TABLE bronze.crm_sales_details';
		TRUNCATE TABLE bronze.crm_sales_details;


		PRINT'INSERTING DATA INTO: bronze.crm_sales_details';
		BULK INSERT bronze.crm_sales_details FROM 'C:\Users\Lenovo\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
		WITH  (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT'>> Load Duration: ' + CAST (DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + 'seconds';
		PRINT'-----------------------------------------------------------'


		PRINT'-----------------------------------------------------';
		PRINT'Loading ERP Tables';
		PRINT'-----------------------------------------------------';

		SET @start_time = GETDATE();
		PRINT'>> TRUNCATE TABLE bronze.erp_loc_az12';
		TRUNCATE TABLE bronze.erp_loc_az12;

	
		PRINT'INSERTING DATA INTO: bronze.erp_loc_az12';
		BULK INSERT bronze.erp_loc_az12
		FROM 'C:\Users\Lenovo\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\CUST_AZ12.csv'
		WITH  (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT'>> Load Duration: ' + CAST (DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + 'seconds';
		PRINT'-----------------------------------------------------------'

		SET @start_time = GETDATE();
		PRINT'>> TRUNCATE TABLE bronze.erp_loc_a101';
		TRUNCATE TABLE bronze.erp_loc_a101;

		PRINT'INSERTING DATA INTO: bronze.erp_loc_a101';
		BULK INSERT bronze.erp_loc_a101
		FROM 'C:\Users\Lenovo\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\LOC_A101.csv'
		WITH  (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT'>> Load Duration: ' + CAST (DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + 'seconds';
		PRINT'-----------------------------------------------------------'



		SET @start_time = GETDATE();
		PRINT'>> TRUNCATING TABLE: bronze.erp_px_cat_g1v2';
		TRUNCATE TABLE bronze.erp_px_cat_g1v2;

		PRINT'INSERTING DATA INTO: bronze.erp_px_cat_g1v2';
		BULK INSERT bronze.erp_px_cat_g1v2
		FROM 'C:\Users\Lenovo\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\PX_CAT_G1V2.csv'
		WITH  (
			FIRSTROW = 2,
			FIELDTERMINATOR = ',',
			TABLOCK
		);
		SET @end_time = GETDATE();
		PRINT'>> Load Duration: ' + CAST (DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + 'seconds';
		PRINT'-----------------------------------------------------------'

		SET @batch_end_time = GETDATE();
		PRINT '==============================================';
		PRINT 'Loading Bronze Layer is Completed';
		PRINT 'Total Load Duration: ' + CAST(DATEDIFF(SECOND, @batch_start_time, @batch_end_time) AS NVARCHAR) + 'seconds';
		PRINT '====================================================';

	END TRY
	BEGIN CATCH
		PRINT'==================================================';
		PRINT'ERROR OCCURED DURING LOADING BRONZE LAYER';
		PRINT'Error Message' + ERROR_MESSAGE();
		PRINT'Error Message' + CAST (ERROR_NUMBER() AS NVARCHAR);
		PRINT'Error Message' + CAST (ERROR_STATE() AS NVARCHAR);

		THROW
		PRINT'==================================================';
	END CATCH

END

GO

EXECUTE bronze.load_bronze

