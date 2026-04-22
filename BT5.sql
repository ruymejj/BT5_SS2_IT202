CREATE TABLE Users (
    UserID INT PRIMARY KEY AUTO_INCREMENT,
    FullName VARCHAR(100) NOT NULL
);

CREATE TABLE Wallets (
    WalletID INT PRIMARY KEY AUTO_INCREMENT,
    UserID INT NOT NULL UNIQUE,
    Balance DECIMAL(12,2) NOT NULL DEFAULT 0,
    
    CONSTRAINT fk_wallet_user 
        FOREIGN KEY (UserID) REFERENCES Users(UserID),

    CONSTRAINT chk_balance_non_negative 
        CHECK (Balance >= 0)                             
);

CREATE TABLE Transactions (
    TransactionID INT PRIMARY KEY AUTO_INCREMENT,        
    WalletID INT NOT NULL,                               
    Type VARCHAR(20) NOT NULL,                           
    Amount DECIMAL(12,2) NOT NULL,                       
    Status VARCHAR(20) NOT NULL DEFAULT 'PENDING',       
    CreatedAt DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_transaction_wallet
        FOREIGN KEY (WalletID) REFERENCES Wallets(WalletID),

    CONSTRAINT chk_amount_positive
        CHECK (Amount > 0), 

    CONSTRAINT chk_type_valid
        CHECK (Type IN ('DEPOSIT', 'WITHDRAW', 'PAYMENT')),

    CONSTRAINT chk_status_valid
        CHECK (Status IN ('PENDING', 'SUCCESS', 'FAILED'))
);