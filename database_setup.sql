

/* 
    Database: WO_Management
    Description: This database is designed to manage work orders for apartment maintenance. 
    It includes tables for landlords, apartment units, tenants, maintenance staff, work order statuses,
    work orders, and assignments of maintenance staff to work orders.
*/


/*

CREATE TABLE dbo.WO_Landlord (
    LandlordID INT PRIMARY KEY,
    LandlordName VARCHAR(100),
    Phone VARCHAR(20),
    Email VARCHAR(100)
);


CREATE TABLE dbo.WO_ApartmentUnit (
    UnitID INT PRIMARY KEY,
    UnitNumber VARCHAR(20),
    Building VARCHAR(50),
    Floor INT,
    LandlordID INT,
    FOREIGN KEY (LandlordID)
        REFERENCES dbo.WO_Landlord(LandlordID)
);


CREATE TABLE dbo.WO_Tenant (
    TenantID INT PRIMARY KEY,
    TenantName VARCHAR(100),
    Phone VARCHAR(20),
    Email VARCHAR(100),
    UnitID INT,
    FOREIGN KEY (UnitID)
        REFERENCES dbo.WO_ApartmentUnit(UnitID)
);


CREATE TABLE dbo.WO_MaintenanceStaff (
    MaintenanceID INT PRIMARY KEY,
    StaffName VARCHAR(100),
    SkillType VARCHAR(50)
);



CREATE TABLE dbo.WO_WorkOrderStatus (
    StatusID INT PRIMARY KEY,
    StatusType VARCHAR(50),
    StatusDate DATE
);



CREATE TABLE dbo.WO_WorkOrder (
    WorkOrderID INT PRIMARY KEY,
    MaintenanceType VARCHAR(100),
    MaintenanceNotes VARCHAR(255),
    ApprovalDate DATE,
    SubmissionDate DATE,
    TenantID INT,
    UnitID INT,
    StatusID INT,
    FOREIGN KEY (TenantID)
        REFERENCES dbo.WO_Tenant(TenantID),
    FOREIGN KEY (UnitID)
        REFERENCES dbo.WO_ApartmentUnit(UnitID),
    FOREIGN KEY (StatusID)
        REFERENCES dbo.WO_WorkOrderStatus(StatusID)
);



CREATE TABLE dbo.WO_Assignment (
    WorkOrderID INT,
    MaintenanceID INT,
    WorkStartDate DATE,
    WorkEndDate DATE,
    PRIMARY KEY (WorkOrderID, MaintenanceID),
    FOREIGN KEY (WorkOrderID)
        REFERENCES dbo.WO_WorkOrder(WorkOrderID),
    FOREIGN KEY (MaintenanceID)
        REFERENCES dbo.WO_MaintenanceStaff(MaintenanceID)
);


*/



SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_NAME LIKE 'WO_%';
