--============================================--
-- Icons Atlas
--============================================--
INSERT INTO IconTextureAtlases	
			(Atlas,								IconSize,	Filename,							IconsPerRow,	IconsPerColumn) 
VALUES		('UNIT_MORE_WONDERS_ATLAS',			256,		'More_Wonders_Units_256.dds',		1,				1),
			('UNIT_MORE_WONDERS_ATLAS',			128,		'More_Wonders_Units_128.dds',		1,				1),
			('UNIT_MORE_WONDERS_ATLAS',			80,			'More_Wonders_Units_80.dds',		1,				1),
			('UNIT_MORE_WONDERS_ATLAS',			64,			'More_Wonders_Units_64.dds',		1,				1),
			('UNIT_MORE_WONDERS_ATLAS',			45,			'More_Wonders_Units_45.dds',		1,				1),
			('UNIT_MORE_WONDERS_FLAG_ATLAS', 	32, 		'More_Wonders_Units_Flags_32.dds',	1, 				1);
--============================================--
-- Workboat recovery
--============================================--
INSERT OR REPLACE INTO UnitGameplay2DScripts 	
			(UnitType, 				SelectionSound, FirstSelectionSound)
SELECT		'UNIT_WORKBOAT',		SelectionSound, FirstSelectionSound
FROM UnitGameplay2DScripts WHERE UnitType = 'UNIT_GALLEY';

INSERT OR REPLACE INTO UnitClasses
			(Type,					Description,				MaxGlobalInstances, MaxTeamInstances, MaxPlayerInstances, InstanceCostModifier, DefaultUnit)
VALUES		('UNITCLASS_WORKBOAT',	'TXT_KEY_UNIT_WORKBOAT',	-1,					-1,				  -1,				  0,					'UNIT_WORKBOAT');

INSERT OR REPLACE INTO Units
			(Type,				Class,					Description,				Civilopedia,								Strategy,								Help,								NoMinorCivGift,	NoMinorCivUU,	Cost,		Moves,		BaseSightRange, CombatClass,			Domain,			CivilianAttackPriority,				DefaultUnitAI,			PrereqTech,		AdvancedStartCost,	WorkRate,	MinAreaSize,	NukeDamageLevel,	UnitArtInfo,				UnitArtInfoEraVariation,	PuppetPurchaseOverride,		ShowInPedia,	MoveRate,		UnitFlagIconOffset,	PortraitIndex,	IconAtlas,			UnitFlagAtlas,			MaxHitPoints,	PurchaseCooldown)
VALUES		('UNIT_WORKBOAT',	'UNITCLASS_WORKBOAT',	'TXT_KEY_UNIT_WORK_BOAT',	'TXT_KEY_CIV5_ANTIQUITY_WORKBOAT_TEXT',		'TXT_KEY_UNIT_WORK_BOAT_STRATEGY',		'TXT_KEY_UNIT_HELP_WORKBOAT',		1,				1,				-1,			3,			1,				'UNITCOMBAT_WORKBOAT',	'DOMAIN_SEA',	'CIVILIAN_ATTACK_PRIORITY_LOW',		'UNITAI_WORKER_SEA',	NULL,			0,					300,		10,				-1,					'ART_DEF_UNIT_WORKBOAT',	1,							0,							1,				'WOODEN_BOAT',	2,					2,				'UNIT_ATLAS_1',		'UNIT_FLAG_ATLAS',		100,			5);

INSERT OR REPLACE INTO Unit_AITypes 	
			(UnitType, 			UnitAIType)
VALUES		('UNIT_WORKBOAT', 	'UNITAI_WORKER_SEA');

INSERT OR REPLACE INTO Unit_Flavors 	
			(UnitType, 			FlavorType,							Flavor)
VALUES		('UNIT_WORKBOAT', 	'FLAVOR_NAVAL_TILE_IMPROVEMENT',	20);

INSERT OR REPLACE INTO Unit_FreePromotions 	
			(UnitType, 			PromotionType)
VALUES		('UNIT_WORKBOAT', 	'PROMOTION_OCEAN_IMPASSABLE_UNTIL_ASTRONOMY');

INSERT OR REPLACE INTO Unit_Builds 
			(UnitType, 			BuildType)
VALUES 		('UNIT_WORKBOAT', 	'BUILD_FISHING_BOATS_NO_KILL'),
			('UNIT_WORKBOAT', 	'BUILD_OFFSHORE_PLATFORM');
--------------------------------------------------------------
--------------------------------------------------------------