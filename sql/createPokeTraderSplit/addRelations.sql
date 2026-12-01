USE poketrader;

CREATE TABLE contains(
	packID VARCHAR(255) NOT NULL,
	cardID INT NOT NULL,
	setCode INT NOT NULL,

	CONSTRAINT FK_Contains_Pack
		FOREIGN KEY(packID, setCode)
        REFERENCES packs(packID, setCode),
	CONSTRAINT FK_Contains_Card
		FOREIGN KEY(cardID, setCode)
        REFERENCES cards(cardID, setCode),
	CONSTRAINT FK_Contains_Set
		FOREIGN KEY(setCode)
        REFERENCES sets(setCode),
    PRIMARY KEY (packID, cardID)
);

CREATE TABLE owns(
	username VARCHAR(255) NOT NULL,
	cardID INT NOT NULL,
	quantity INT NOT NULL DEFAULT 0,

	CONSTRAINT FK_User_To_Card
		FOREIGN KEY(username)
        REFERENCES users(username),
	CONSTRAINT FK_Card_To_User
		FOREIGN KEY(cardID)
        REFERENCES cards(cardID),
	CONSTRAINT CHK_Quantity
		CHECK (quantity >= 0),
	PRIMARY KEY (username, cardID)
);

CREATE TABLE friends (
	userA VARCHAR(255) NOT NULL,
	userB VARCHAR(255) NOT NULL,
	status VARCHAR(255) NOT NULL,
  
	CONSTRAINT FK_UserA
		FOREIGN KEY (userA)
        REFERENCES users(username),
	CONSTRAINT FK_UserB
		FOREIGN KEY (userB)
        REFERENCES users(username),
	CONSTRAINT FK_Not_Self
		CHECK (userA <> userB),
	PRIMARY KEY (userA, userB)
);

CREATE TABLE ruleCardsByRarity (
    ruleSetID INT NOT NULL,
    rarityClass VARCHAR(255) NOT NULL,
    quantity INT NOT NULL DEFAULT 0,
    upgradeRate DECIMAL(5,4) NOT NULL DEFAULT 0.0000,

    CONSTRAINT FK_RuleCardsByRarity_RuleSet
        FOREIGN KEY (ruleSetID)
        REFERENCES ruleSets(ruleSetID),
    CONSTRAINT FK_RuleCardsByRarity_Class
        FOREIGN KEY (rarityClass)
        REFERENCES rarityClasses(rarityClass),
    CONSTRAINT CHK_RuleCardsByRarity_Quantity
        CHECK (quantity >= 0),
	CONSTRAINT CHK_RuleCardsByRarity_UpgradeRate
		CHECK (upgradeRate >= 0.0000 AND upgradeRate <= 1.0000),
    PRIMARY KEY (ruleSetID, rarityClass)
);