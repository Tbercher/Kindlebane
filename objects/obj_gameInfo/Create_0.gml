if (instance_number(obj_gameInfo) > 1) {
    instance_destroy();
    exit;
}

show_debug_message("GAMEINFO CREATE START");
kindling = 100;
kindling_reward_message = false;

// Placeholder Sprites
placeholderSprites = {
    placeholderAbilityNonSpecific: spr_placeholderAbilitySpecific,
    placeholderAbilityCondemned: spr_placeholderAbility1,
    placeholderAbilityWoodsman: spr_placeholderAbility2,
    placeholderAbilityApprentice: spr_placeholderAbility3,
    placeholderAbilityLamplighter: spr_placeholderAbility4,
    winner: spr_victory,
    loser: spr_failure
}

// General Game Information
dynamicUISprites = {
    winner: spr_victory,
    loser: spr_failure
};

abilitySprites = {
    nonSpecific: placeholderSprites.placeholderAbilityNonSpecific,
    magicBolt: placeholderSprites.placeholderAbilityCondemned,
    fireBall: spr_condemnedBolt, //placeholderSprites.placeholderAbilityCondemned,
    lightningBolt: spr_condemnedLightning, //placeholderSprites.placeholderAbilityCondemned,
    spellCharge: spr_condemnedChargeUp, //placeholderSprites.placeholderAbilityCondemned,
    quake: spr_condemnedBolt, //placeholderSprites.placeholderAbilityCondemned,
    woodsmanDropkick: placeholderSprites.placeholderAbilityWoodsman,
    charge: spr_woodsmanCharge, //placeholderSprites.placeholderAbilityWoodsman,
    counter: spr_woodsmanCounter, //placeholderSprites.placeholderAbilityWoodsman,
    taunt: spr_woodsmanTaunt, //placeholderSprites.placeholderAbilityWoodsman,
    battleCry: spr_woodsmanBattleCry, //placeholderSprites.placeholderAbilityWoodsman,
    apprenticeSlash: placeholderSprites.placeholderAbilityApprentice,
    flurry: spr_apprenticeFlurry, //placeholderSprites.placeholderAbilityApprentice,
    cleave: spr_apprenticeCleave, //placeholderSprites.placeholderAbilityApprentice,
    stab: spr_apprenticeStab, //placeholderSprites.placeholderAbilityApprentice,
    recklessStrike: spr_apprenticeRecklessStrike, //placeholderSprites.placeholderAbilityApprentice,
    punch: spr_lamplighterCurse, //placeholderSprites.placeholderAbilityLamplighter,
    heal: spr_lamplighterHeal, //placeholderSprites.placeholderAbilityLamplighter,
    curse: spr_lamplighterCurse, //placeholderSprites.placeholderAbilityLamplighter,
    enhance: spr_lamplighterEnhance, //placeholderSprites.placeholderAbilityLamplighter,
    vigorate: spr_lamplighterInvigorate //placeholderSprites.placeholderAbilityLamplighter
};

var slashSplash = {
    sprite: spr_apprenticeCleave,
    splashX: 960,
    splashY: 380,
    splashScale: 0.55
};

var flurrySplash = {
    sprite: spr_apprenticeFlurry,
    splashX: 960,
    splashY: 360,
    splashScale: 0.45
};

var cleaveSplash = {
    sprite: spr_apprenticeCleave,
    splashX: 960,
    splashY: 410,
    splashScale: 0.55
};

var stabSplash = {
    sprite: spr_apprenticeStab,
    splashX: 960,
    splashY: 420,
    splashScale: 0.55
};

var recklessStrikeSplash = {
    sprite: spr_apprenticeRecklessStrike,
    splashX: 960,
    splashY: 340,
    splashScale: 0.35
};

var woodsmanDropkickSplash = {
    sprite: spr_woodsmanCharge,
    splashX: 960,
    splashY: 300,
    splashScale: 0.18
};

var chargeSplash = {
    sprite: spr_woodsmanCharge,
    splashX: 960,
    splashY: 350,
    splashScale: 0.5
};

var counterSplash = {
    sprite: spr_woodsmanCounter,
    splashX: 960,
    splashY: 350,
    splashScale: 0.5
};

var tauntSplash = {
    sprite: spr_woodsmanTaunt,
    splashX: 960,
    splashY: 480,
    splashScale: 0.35
};

var battleCrySplash = {
    sprite: spr_woodsmanBattleCry,
    splashX: 960,
    splashY: 350,
    splashScale: 0.5
};

var magicBoltSplash = {
    sprite: spr_condemnedBolt,
    splashX: 960,
    splashY: 550,
    splashScale: 0.5
};

var fireBallSplash = {
    sprite: spr_condemnedBolt,
    splashX: 960,
    splashY: 550,
    splashScale: 0.5
};

var lightningBoltSplash = {
    sprite: spr_condemnedLightning,
    splashX: 960,
    splashY: 550,
    splashScale: 0.5
};

var spellChargeSplash = {
    sprite: spr_condemnedChargeUp,
    splashX: 960,
    splashY: 550,
    splashScale: 0.55
};

var quakeSplash = {
    sprite: spr_condemnedQuake,
    splashX: 960,
    splashY: 250,
    splashScale: 0.5
};

var punchSplash = {
    sprite: spr_lamplighterCurse,
    splashX: 960,
    splashY: 550,
    splashScale: 0.55
};

var healSplash = {
    sprite: spr_lamplighterHeal,
    splashX: 960,
    splashY: 250,
    splashScale: 0.45
};

var curseSplash = {
    sprite: spr_lamplighterCurse,
    splashX: 960,
    splashY: 550,
    splashScale: 0.55
};

var enhanceSplash = {
    sprite: spr_lamplighterEnhance,
    splashX: 960,
    splashY: 330,
    splashScale: 0.43
};

var vigorateSplash = {
    sprite: spr_lamplighterInvigorate,
    splashX: 960,
    splashY: 350,
    splashScale: 0.35
};


// Enemy attack art has not been added to the game yet.
var biteSplash = {
    sprite: spr_lostHollowAttack,
    splashX: 960,
    splashY: 300,
    splashScale: 0.18
};

var enemySlashSplash = {
    sprite: spr_lostHollowAttack,
    splashX: 960,
    splashY: 300,
    splashScale: 0.18
};

var yeetSplash = {
    sprite: spr_lostHollowAttack,
    splashX: 960,
    splashY: 300,
    splashScale: 0.18
};

var enemyPunchSplash = {
    sprite: spr_lostHollowAttack,
    splashX: 960,
    splashY: 300,
    splashScale: 0.18
};

var slamSplash = {
    sprite: spr_lostHollowAttack,
    splashX: 960,
    splashY: 300,
    splashScale: 0.18
};

var guardSplash = {
    sprite: spr_lostHollowAttack,
    splashX: 960,
    splashY: 300,
    splashScale: 0.18
};

var enemyFireballSplash = {
    sprite: spr_lostHollowAttack,
    splashX: 960,
    splashY: 300,
    splashScale: 0.18
};

var enemyFireballAoeSplash = {
    sprite: spr_lostHollowAttack,
    splashX: 960,
    splashY: 300,
    splashScale: 0.18
};

var hexSplash = {
    sprite: spr_lostHollowAttack,
    splashX: 960,
    splashY: 300,
    splashScale: 0.18
};



abilitySplashSprites = {
	nonSpecific: slashSplash,
	apprenticeSlash: slashSplash,
	flurry: flurrySplash,
	cleave: cleaveSplash,
	stab: stabSplash,
	recklessStrike: recklessStrikeSplash,
	woodsmanDropkick: woodsmanDropkickSplash,
	charge: chargeSplash,
	counter: counterSplash,
	taunt: tauntSplash,
	battleCry: battleCrySplash,
	magicBolt: magicBoltSplash,
	fireBall: fireBallSplash,
	lightningBolt: lightningBoltSplash,
	spellCharge: spellChargeSplash,
	quake: quakeSplash,
	punch: punchSplash,
	heal: healSplash,
	curse: curseSplash,
	enhance: enhanceSplash,
	vigorate: vigorateSplash,
	bite: biteSplash,
	enemySlash: enemySlashSplash,
	yeet: yeetSplash,
	enemyPunch: enemyPunchSplash,
	slam: slamSplash,
	guard: guardSplash,
	enemyFireball: enemyFireballSplash,
	enemyFireballAoe: enemyFireballAoeSplash,
	hex: hexSplash
}

// Attack values for abilities with spray so that spray value can be calculated arithmetically
var _cleaveAttack = 150;
var _chargeAttack = 100;
var _quakeAttack = 150;
var _quakeMagicAttack = 150;

/// @doc-abilities
abilities = {
    /// @doc-abilities-ability Slash
    apprenticeSlash: {
        name: "Slash",
        description: "A basic physical attack with a sword.",
        cost: 0,
        attack: 50,
        magicAttack: 0,
        spray: 0,

        sprite: abilitySprites.apprenticeSlash,
		//splash art for the ability
		splash: abilitySplashSprites.apprenticeSlash,
		sound: slash,
    },
    /// @doc-abilities-ability Flurry
    flurry: {
        name: "Flurry",
        description: "Makes consecutive attacks against a single enemy that deal large physical damage.",
        cost: 0,
        attack: 200,
        magicAttack: 0,
        spray: 0,
        sprite: abilitySprites.flurry,
		splash: abilitySplashSprites.flurry,
		sound: flurry,
    },
    /// @doc-abilities-ability Cleave
    cleave: {
        name: "Cleave",
        description: "Attacks a single enemy and hits adjacent enemies for 75% damage.",
        cost: 0,
        attack: _cleaveAttack,
        magicAttack: 0,
        spray: floor(_cleaveAttack * 0.75),
        sprite: abilitySprites.cleave,
		splash: abilitySplashSprites.cleave,
		sound: cleave,
    },
    /// @doc-abilities-ability Stab
    stab: {
        name: "Stab",
        description: "Attacks one enemy for physical damage and causes Bleed.",
        cost: 0,
        attack: 100,
        magicAttack: 0,
        spray: 0,
        sprite: abilitySprites.stab,
        lingeringEffectDamage: 20,
        effectType: "bleed",
		splash: abilitySplashSprites.stab,
		sound: slash,
    },
    /// @doc-abilities-ability Reckless Strike
    recklessStrike: {
        name: "Reckless Strike",
        description: "Deals massive physical damage to a single enemy while lowering its defences for 1 turn.",
        cost: 50,
        isUltimate: true,
        attack: 300,
        magicAttack: 0,
        spray: 0,
        sprite: abilitySprites.recklessStrike,
        lowersDefense: true,
		splash: abilitySplashSprites.recklessStrike,
		sound: reckless_strike,
    },
    /// @doc-abilities-ability Dropkick
    woodsmanDropkick: {
        name: "Dropkick",
        description: "A basic physical attack with a shield.",
        cost: 0,
        attack: 50,
        magicAttack: 0,
        spray: 0,
        sprite: abilitySprites.woodsmanDropkick,
		splash: abilitySplashSprites.woodsmanDropkick,
		sound: dropkick,
    },
    /// @doc-abilities-ability Charge
    charge: {
        name: "Charge",
        description: "Charges a single enemy, hits adjacent enemies for 50% damage, and stuns the main target.",
        cost: 0,
        attack: _chargeAttack,
        magicAttack: 0,
        spray: _chargeAttack * 0.5,
        sprite: abilitySprites.charge,
        stuns: true,
		splash: abilitySplashSprites.charge,
		sound: charge,
    },
    /// @doc-abilities-ability Counter
    counter: {
        name: "Counter",
        description: "Readies a defensive stance for 1 turn and deals increased physical damage next turn based on attacks received.",
        cost: 0,
        attack: 0,
        magicAttack: 0,
        spray: 0,
        sprite: abilitySprites.counter,
        isCounter: true,
		splash: abilitySplashSprites.counter,
		sound: counter,
    },
    /// @doc-abilities-ability Taunt
    taunt: {
        name: "Taunt",
        description: "Taunts a single enemy and reduces all damage taken for 2 turns.",
        cost: 0,
        attack: 0,
        magicAttack: 0,
        spray: 0,
        sprite: abilitySprites.taunt,
        taunts: true,
		splash: abilitySplashSprites.taunt,
		sound: taunt,
    },
    /// @doc-abilities-ability Battle Cry
    battleCry: {
        name: "Battle Cry",
        description: "Taunts all enemies while reducing enemy damage.",
        cost: 50,
        isUltimate: true,
        attack: 0,
        magicAttack: 0,
        spray: 0,
        sprite: abilitySprites.battleCry,
        tauntsAll: true,
		splash: abilitySplashSprites.battleCry,
		sound: battlecry,
    },
    /// @doc-abilities-ability Magic Bolt
    magicBolt: {
        name: "Magic Bolt",
        description: "A basic magic attack with a grimoire.",
        cost: 0,
        attack: 0,
        magicAttack: 50,
        spray: 0,
        sprite: abilitySprites.magicBolt,
		splash: abilitySplashSprites.magicBolt,
		sound: magic_bolt,
    },
    /// @doc-abilities-ability Fire Ball
    fireBall: {
        name: "Fire Ball",
        description: "Shoots a fireball at a single enemy for magic damage and causes Burn.",
        cost: 0,
        attack: 0,
        magicAttack: 100,
        spray: 0,
        sprite: abilitySprites.fireBall,
        lingeringEffectDamage: 30,
        effectType: "burn",
		splash: abilitySplashSprites.fireBall,
		sound: fireball,
    },
    /// @doc-abilities-ability Lightning Bolt
    lightningBolt: {
        name: "Lightning Bolt",
        description: "Fires a lightning bolt at a single enemy that deals massive magic damage.",
        cost: 0,
        attack: 0,
        magicAttack: 150,
        spray: 0,
        sprite: abilitySprites.lightningBolt,
		splash: abilitySplashSprites.lightningBolt,
		sound: lightning_bolt,
    },
    /// @doc-abilities-ability Spell Charge
    spellCharge: {
        name: "Charge",
        description: "Prepares a spell and increases its damage.",
        cost: 0,
        attack: 0,
        magicAttack: 0,
        spray: 0,
        sprite: abilitySprites.spellCharge,
        spellCharge: true,
		splash: abilitySplashSprites.spellCharge,
		sound: chargeup,
    },
    /// @doc-abilities-ability Quake
    quake: {
        name: "Quake",
        description: "Splits the ground beneath enemies, dealing area-of-effect magic damage and stunning them.",
        cost: 50,
        isUltimate: true,
        attack: 0,
        spray: floor(_quakeAttack * 0.75),
        magicAttack: _quakeMagicAttack,
        sprite: abilitySprites.quake,
        stuns: true,
		splash: abilitySplashSprites.quake,
		sound: quake,
    },
    /// @doc-abilities-ability Punch
    punch: {
        name: "Punch",
        description: "A basic physical attack.",
        cost: 0,
        attack: 50,
        magicAttack: 0,
        spray: 0,
        sprite: abilitySprites.punch,
		splash: abilitySplashSprites.punch,
		sound: punch,
    },
    /// @doc-abilities-ability Heal
    heal: {
        name: "Heal",
        description: "Heals a single ally.",
        cost: 0,
        attack: 0,
        magicAttack: 100,
        spray: 0,
        healAmount: 150,
        isHeal: true,
        sprite: abilitySprites.heal,
		splash: abilitySplashSprites.heal,
		sound: heal,
    },
    /// @doc-abilities-ability Curse
    curse: {
        name: "Curse",
        description: "Silences a single target and reduces its defences for 1 turn.",
        cost: 0,
        attack: 0,
        magicAttack: 100,
        spray: 0,
        isCurse: true,
        sprite: abilitySprites.curse,
		splash: abilitySplashSprites.curse,
		sound: curse,
    },
    /// @doc-abilities-ability Enhance
    enhance: {
        name: "Enhance",
        description: "Buffs a single ally's damage for 2 turns.",
        cost: 0,
        attack: 0,
        magicAttack: 100,
        spray: 0,
        isEnhance: true,
        sprite: abilitySprites.enhance,
		splash: abilitySplashSprites.enhance,
		sound: enhance,
    },
    /// @doc-abilities-ability Vigorate
    vigorate: {
        name: "Vigorate",
        description: "Heals all allies while the Cleric loses 70% of its health.",
        cost: 50,
        isUltimate: true,
        attack: 0,
        magicAttack: 150,
        spray: 0,
        isVigorate: true,
        healAmount: 250,
        sprite: abilitySprites.vigorate,
		splash: abilitySplashSprites.vigorate,
		sound: invigorate,
		
    },
	 /// @doc-abilities-ability bite
    bite: {
        name: "bite",
        description: "Chomp.",
        cost: 0,
        attack: 55,
        magicAttack: 0,
        spray: 0,

        sprite: abilitySprites.apprenticeSlash,
		//splash art for the ability
		splash: abilitySplashSprites.bite,
		sound: bite,
    },
	 /// @doc-abilities-ability enemySlash
    enemySlash: {
        name: "Slash",
        description: "A basic physical attack with a sword.",
        cost: 0,
        attack: 75,
        magicAttack: 0,
        spray: 0,

        sprite: abilitySprites.apprenticeSlash,
		//splash art for the ability
		splash: abilitySplashSprites.enemySlash,
		sound: slash,
    },
	 /// @doc-abilities-ability yeet
    yeet: {
        name: "Yeet",
        description: "Throwing a rock.",
        cost: 0,
        attack: 65,
        magicAttack: 0,
        spray: 0,

        sprite: abilitySprites.apprenticeSlash,
		//splash art for the ability
		splash: abilitySplashSprites.yeet,
		sound: rock_throw,
    },
	 /// @doc-abilities-ability enemyPunch
    enemyPunch: {
        name: "Punch",
        description: "A basic punch.",
        cost: 0,
        attack: 50,
        magicAttack: 0,
        spray: 0,

        sprite: abilitySprites.apprenticeSlash,
		//splash art for the ability
		splash: abilitySplashSprites.enemyPunch,
		sound: punch,
    },
	 /// @doc-abilities-ability Slam
    slam: {
        name: "slam",
        description: "A body slam.",
        cost: 0,
        attack: 90,
        magicAttack: 0,
        spray: 0,

        sprite: abilitySprites.apprenticeSlash,
		//splash art for the ability
		splash: abilitySplashSprites.slam,
		sound: slam,
    },
	 /// @doc-abilities-ability guard
    guard: {
        name: "Guard",
        description: "A basic physical guard.",
        cost: 0,
        attack: 0,
        magicAttack: 0,
        spray: 0,
		taunts: true,

        sprite: abilitySprites.apprenticeSlash,
		//splash art for the ability
		splash: abilitySplashSprites.guard,
		sound: taunt,
    },
	/// @doc-abilities-ability enemyFireball
    enemyFireball: {
        name: "Fireball",
        description: "Shoots a single fireball.",
        cost: 0,
        attack: 0,
        magicAttack: 75,
        spray: 0,
        lingeringEffectDamage: 15,
        effectType: "burn",
        sprite: abilitySprites.fireBall,
        splash: abilitySplashSprites.enemyFireball,
		sound: fireball,
    },
	/// @doc-abilities-ability enemyFireballAoe
    enemyFireballAoe: {
        name: "Fireball Aoe",
        description: "Shoots a fireball that splashes onto adjacent targets.",
        cost: 0,
        attack: 0,
        magicAttack: 70,
        spray: 45,
        sprite: abilitySprites.fireBall,
        splash: abilitySplashSprites.enemyFireballAoe,
		sound:fireball,
    },
	/// @doc-abilities-ability Hex
    hex: {
        name: "Hex",
        description: "Hexa a single target and reduces its defences for 1 turn.",
        cost: 0,
        attack: 0,
        magicAttack: 100,
        spray: 0,
        isCurse: true,
        sprite: abilitySprites.curse,
		splash: abilitySplashSprites.hex,
		sound: curse,
    },
}

characterSprites = {
    woodsman: spr_woodsmanIdle,
    apprentice: spr_apprenticeIdle,
    condemned: spr_condemnedIdle,
    lamplighter: spr_lamplighterIdle,
    enemy1: spr_lostHollowIdle,
    enemy2: spr_lostHollowIdle,
    enemy3: spr_lostHollowIdle,
    enemy4: spr_lostHollowIdle,
    boss: spr_boss
};
	
dialogueSprites = {
    nonSpecific: spr_placeholderHeadshot,
    woodsman: spr_woodsmanIdle,
    apprentice: spr_apprenticeIdle,
    condemned: spr_condemnedIdle,
    lamplighter: spr_lamplighterIdle
};

headshotSprites = {
    nonSpecific: spr_placeholderHeadshot,
    woodsman: spr_woodsmanPortrait,
    apprentice: spr_apprenticePortrait,
    condemned: spr_condemnedPortrait,
    lamplighter: spr_lamplighterPortrait,
    enemy1: spr_lostHollowIdle,
    enemy2: spr_lostHollowIdle,
    enemy3: spr_lostHollowIdle,
    enemy4: spr_lostHollowIdle,
    boss: spr_boss // Swap with boss portrait
};

// PLEASE NOTE THAT ATTACK VALUES ARE MULTIPLIERS, NOT FLAT DAMAGE VALUES
/// @doc-characters
characters = {
    /// @doc-characters-character Apprentice
    apprentice: {
        name: "Apprentice",
        className: "Apprentice",
        description: "A sword-wielding apprentice.",
        attack: 1,
        defense: 15,
        magicAttack: 1, // Testing magic attack
        // magicAttack: 0, // Actual magic attack
        magicDefense: 10,
        myHealth: 500,
        isPlaceholder: true,
        weapon: "Sword",
        basicAttack: abilities.apprenticeSlash,
        //abilities: [abilities.enhance, abilities.vigorate, abilities.cleave, abilities.cleave], // test abilities
        abilities: [abilities.flurry, abilities.cleave, abilities.stab, abilities.recklessStrike], // Original abilities
        ultimate: abilities.recklessStrike,
		sprite: characterSprites.apprentice,
        headshot: headshotSprites.apprentice
    },
    /// @doc-characters-character Woodsman
    woodsman: {
        name: "The Woodsman",
        className: "Woodsman",
        description: "A shield-bearing woodsman.",
        attack: 1,
        defense: 25,
        magicAttack: 0,
        magicDefense: 15,
        myHealth: 500,
        isPlaceholder: true,
        weapon: "Big Ass Shield",
        basicAttack: abilities.woodsmanDropkick,
        //abilities: [abilities.cleave], //fake abilities for testing
        abilities: [abilities.charge, abilities.counter, abilities.taunt, abilities.battleCry], // Original abilities
        ultimate: abilities.battleCry,
		sprite: characterSprites.woodsman,
        headshot: headshotSprites.woodsman
    },
    /// @doc-characters-character Condemned
    condemned: {
        name: "Condemned",
        village: "Lawhold",
        className: "Condemned",
        description: "A Condemned survivor from Lawhold.",
        attack: 1,
        defense: 10,
        magicAttack: 1.15,
        magicDefense: 25,
        myHealth: 500,
        isPlaceholder: true,
        abilities: [abilities.fireBall, abilities.lightningBolt, abilities.spellCharge, abilities.quake],
        ultimate: abilities.quake,
        sprite: characterSprites.condemned,
        headshot: headshotSprites.condemned
    },
    /// @doc-characters-character Lamplighter
    lamplighter: {
        name: "Lamplighter",
        village: "Lumenhall",
        className: "Lamplighter",
        description: "A Lamplighter from Lumenhall.",
        attack: 1,
        defense: 10,
        magicAttack: 1,
        magicDefense: 15,
        myHealth: 500,
        isPlaceholder: true,
        abilities: [abilities.heal, abilities.curse, abilities.enhance, abilities.vigorate],
        ultimate: abilities.vigorate,
        sprite: characterSprites.lamplighter,
        headshot: headshotSprites.lamplighter
    },
	/// @doc-characters-character Enemy1
    enemy1: {
        name: "Enemy1",
        village: "",
        className: "firstEnemy",
        description: "It bites and slashes.",
        attack: 1,
        defense: 50,
        magicAttack: 0,
        magicDefense: 25,
        myHealth: 500,
        isPlaceholder: true,
        abilities: [abilities.bite, abilities.enemySlash],
        sprite: characterSprites.enemy1,
        headshot: headshotSprites.enemy1
    },
	/// @doc-characters-character Enemy2
    enemy2: {
        name: "Enemy2",
        village: "",
        className: "secondEnemy",
        description: "throws rock.",
        attack: 1,
        defense: 50,
        magicAttack: 0,
        magicDefense: 25,
        myHealth: 500,
        isPlaceholder: true,
        abilities: [abilities.yeet],
        sprite: characterSprites.enemy2,
        headshot: headshotSprites.enemy2
    },
	/// @doc-characters-character Enemy3
    enemy3: {
        name: "Enemy3",
        village: "",
        className: "thirdEnemy",
        description: "It tanks.",
        attack: 1,
        defense: 50,
        magicAttack: 0,
        magicDefense: 25,
        myHealth: 500,
        isPlaceholder: true,
        abilities: [abilities.enemyPunch, abilities.slam, abilities.guard],
        sprite: characterSprites.enemy3,
        headshot: headshotSprites.enemy3
    },
	/// @doc-characters-character Enemy4
    enemy4: {
        name: "Enemy4",
        village: "",
        className: "fourthEnemy",
        description: "It magics.",
        attack: 1,
        defense: 50,
        magicAttack: 0.85,
        magicDefense: 25,
        myHealth: 500,
        isPlaceholder: true,
        abilities: [abilities.enemyFireball, abilities.enemyFireballAoe, abilities.hex],
        sprite: characterSprites.enemy4,
        headshot: headshotSprites.enemy4
    },
	/// @doc-characters-character Boss
	boss: {
        name: "placeholder",
        village: "Boss Lair",
        className: "Boss",
        description: "The final boss.",
        isBoss: true,
        attack: 0.9,
        defense: 20,
        magicAttack: 0.9,
        magicDefense: 20,
        myHealth: 1400,
        isPlaceholder: true,
        abilities: [abilities.slam, abilities.cleave, abilities.enemyFireballAoe, abilities.hex],
        sprite: characterSprites.boss,
        headshot: headshotSprites.boss
    }
	
};



/// @doc-villages
villages = {
	/// @doc-villages-village Stonehearth
    stonehearth: {
        name: "Stonehearth",
		icon: spr_stonehearthIcon,
		backgroundSprite: spr_stonehearthBackground,
        backgroundX: 1020,
        backgroundY: 70,
        backgroundScaleX: 0.55,
        backgroundScaleY: 0.55,
		
        conquered: false,
        team: [
            characters.enemy1,
            characters.enemy2,
            characters.enemy3,
            characters.enemy4
        ],
    },
    /// @doc-villages-village Loamvale
    loamvale: {
        name: "Loamvale",
		icon: spr_loamvaleIcon,
		backgroundSprite: spr_loamvaleBackground,
        backgroundX: 1020,
        backgroundY: 70,
        backgroundScaleX: 0.55,
        backgroundScaleY: 0.55,
		
        conquered: false,
        team: [
            characters.enemy1,
            characters.enemy2,
            characters.enemy3,
            characters.enemy4
        ],
    },
    /// @doc-villages-village Lawhold
    lawhold: {
        name: "Lawhold",
		icon: spr_lawholdIcon,
		backgroundSprite: spr_lawholdBackground,
        backgroundX: 1020,
        backgroundY: 70,
        backgroundScaleX: 0.55,
        backgroundScaleY: 0.55,
		
        conquered: false,
        team: [
            characters.enemy1,
            characters.enemy2,
            characters.enemy3,
            characters.enemy4
        ],
    },
    /// @doc-villages-village Lumenhall
    lumenhall: {
        name: "Lumenhall",
		icon: spr_lumenhallIcon,
		backgroundSprite: spr_lumenhallBackground,
        backgroundX: 1020,
        backgroundY: 160,
        backgroundScaleX: 0.55,
        backgroundScaleY: 0.55,
		
        conquered: false,
        team: [
            characters.enemy1,
            characters.enemy2,
            characters.enemy3,
            characters.enemy4
        ],
    },
	/// @doc-villages-village Boss
    boss: {
        name: "Boss Lair",
        icon: spr_mountainIcon,
		backgroundSprite: spr_mountainPeakBackground,
		backgroundX: 800,
        backgroundY: 70,
        backgroundScaleX: 0.55,
        backgroundScaleY: 0.55,
        conquered: false,
        team: [
            characters.boss
        ],
    },
};

// Game Save Info
/// @doc-team Initial Player Team
playerTeam = {
        members: [characters.woodsman, characters.apprentice, characters.condemned, characters.lamplighter]
};

if (!variable_global_exists("levels")) {
	init_level_data();
}

if (variable_global_exists("current_level")
&& global.current_level >= 0
&& global.current_level < array_length(global.levels)) {
	currentVillage = global.levels[global.current_level].village_key;
}
else {
	currentVillage = "stonehearth";
}

storyRoutes = {
    apprentice : "apprentice",
    woodsman : "woodsman",
    condemned : "condemned",
    lamplighter : "lamplighter"
};

// Scenes
storyScenes = {

    apprentice : [

        [
            {
                name: "Apprentice",
                msg: "Scene 1 Line 1"
            },

            {
                name: "Apprentice",
                msg: "Scene 1 Line 2"
            }
        ],

        [
            {
                name: "Apprentice",
                msg: "Scene 2 Line 1"
            },

            {
                name: "Apprentice",
                msg: "Scene 2 Line 2"
            }
        ]
    ],

    condemned : [

        [
            {
                name: "Condemned",
                msg: "Condemned Scene 1"
            }
        ]
    ],
	
	woodsman : [
		// Village 1
		[
		    {
		        name: "",
		        msg: "The last of the Hollows collapses into ash and splintered bark."
		    },

		    {
		        name: "",
		        msg: "The bonfire roars behind you, its flames fed by fresh kindling. Light spills across the ruined village, yet no warmth follows."
		    },

		    {
		        name: "",
		        msg: "Around your neck hangs a tarnished amulet. Its metal is worn smooth by years of restless hands."
		    },

		    {
		        name: "",
		        msg: "A promise was once bound to it."
		    },

		    {
		        name: "",
		        msg: "You search the gathered survivors. Faces drift through the firelight. None belong to Song."
		    },

		    {
		        name: "Woodsman",
		        msg: "Song..."
		    },

		    {
		        name: "",
		        msg: "The name feels distant. Like a voice heard through heavy rain."
		    },

		    {
		        name: "",
		        msg: "Yet the feeling remains. A duty. A purpose."
		    },

		    {
		        name: "",
		        msg: "You know only that she must be found."
		    },

		    {
		        name: "",
		        msg: "Beyond the village the woods wait in silence. Black branches claw at the night sky."
		    },

		    {
		        name: "",
		        msg: "You tighten your grip upon the axe and step into the darkness."
		    }
		],


	    // Village 2
	    [
	        {
	            name: "",
	            msg: "The village burns with a newfound warmth. Yet the folk gathered beneath its light bear little comfort in their faces."
	        },

	        {
	            name: "",
	            msg: "An old man stands upon the stoop of a ruined dwelling, leaning upon a crooked walking stick. His eyes follow you as you pass."
	        },

	        {
	            name: "Old Man",
	            msg: "Ah... I know you. The Woodsman, aren't you? Strange blessing, that trade of yours. The trees have taken to walking, and their roots hunger for flesh."
	        },

	        {
	            name: "Old Man",
	            msg: "Your sister passed through here, some hours hence. Song, was it? A determined lass. Had somewhere to be, though... damned if I can remember where."
	        },

	        {
	            name: "Woodsman",
	            msg: "We were separated. Which way did she go?"
	        },

	        {
	            name: "",
	            msg: "The old man gestures toward the treeline. His hand trembles."
	        },

	        {
	            name: "Old Man",
	            msg: "East, I reckon. Though the road's no road now. Mind yourself, Woodsman."
	        },

	        {
	            name: "",
	            msg: "You follow the trail into the dark. The old man's words linger. Somewhere beyond the trees, Song walks alone."
	        }
	    ],

	    // Village 3
	    [
	        {
	            name: "",
	            msg: "The bonfire crackles against the cold. Its light crawls across faces hollowed by fear and sleeplessness."
	        },

	        {
	            name: "",
	            msg: "You inquire after your sister. A young woman, scarcely older than Song, turns to you."
	        },

	        {
	            name: "Young Woman",
	            msg: "A traveler? Aye, one came through. We begged her to stay. Foolish thing, venturing beyond the light."
	        },

	        {
	            name: "Young Woman",
	            msg: "Short dark hair, like yours. And those eyes... I remember those eyes."
	        },

	        {
	            name: "",
	            msg: "She furrows her brow."
	        },

	        {
	            name: "Young Woman",
	            msg: "She gave her name. I'm certain of it. But... no. It's gone from me."
	        },

	        {
	            name: "",
	            msg: "Your fingers close around the tarnished amulet."
	        },

	        {
	            name: "",
	            msg: "Beneath an ancient oak, a promise was made. The words have grown faint, yet their weight remains."
	        },

	        {
	            name: "",
	            msg: "You turn toward the forest. The trees sway in the darkness, their branches scraping together like teeth."
	        }
	    ],

	    // Village 4
	    [
	        {
	            name: "",
	            msg: "Your axe cleaves through the Hollow's brittle frame. Charred wood scatters across the earth."
	        },

	        {
	            name: "",
	            msg: "As you wrench the blade free, something stirs amongst the remains."
	        },

	        {
	            name: "",
	            msg: "A pallid hand twitches. Blackened bark grows across its flesh. Beneath the tangled roots of its neck, bronze glimmers in the firelight."
	        },

	        {
	            name: "",
	            msg: "An amulet."
	        },

	        {
	            name: "",
	            msg: "You kneel and pull it free."
	        },

	        {
	            name: "",
	            msg: "The Hollow's head turns. Its dead lips stir."
	        },

	        {
	            name: "Song",
	            msg: "...Do you remember me?"
	        },

	        {
	            name: "",
	            msg: "You stare into its face."
	        },

	        {
	            name: "",
	            msg: "Something familiar. A name upon the tip of your tongue. A voice buried beneath the years."
	        },

	        {
	            name: "",
	            msg: "Silence..."
	        },

	        {
	            name: "",
	            msg: "The Woodsman rises. The amulet hangs from his hand."
	        },

	        {
	            name: "",
	            msg: "Beyond the bonfire, the woods stretch into darkness."
	        },

	        {
	            name: "",
	            msg: "He must continue his search. For... someone. Someone important."
	        }
	    ],
		
		// village 5
		[
		    {
		        name: "",
		        msg: "The old man falls to his knees beside the blackened bonfire. For a long while, he says nothing."
		    },

		    {
		        name: "Old Man",
		        msg: "Do you know how many names I carried?"
		    },

		    {
		        name: "Old Man",
		        msg: "Father. Son. Keeper. Ashbearer."
		    },

		    {
		        name: "Old Man",
		        msg: "When my father burned, they placed the kindling in my hands. When I returned from the darkness, they gave my own kindling to my son."
		    },

		    {
		        name: "",
		        msg: "His gaze drifts to the mountain beyond the black cliffs and dark clouds."
		    },

		    {
		        name: "Old Man",
		        msg: "Generations fed the flame. Not to save themselves. To save strangers they would never meet."
		    },

		    {
		        name: "Old Man",
		        msg: "And when it was my turn to watch my boy burn... I found I no longer believed the world worth the price."
		    },

		    {
		        name: "",
		        msg: "The wind howls through the peak. Somewhere below, distant bonfires flicker against the darkness."
		    },

		    {
		        name: "Old Man",
		        msg: "I was tired."
		    },

		    {
		        name: "",
		        msg: "He places a trembling hand upon the cold bonfire."
		    },

		    {
		        name: "Old Man",
		        msg: "That is all."
		    },

		    {
		        name: "",
		        msg: "His hand slips away."
		    },

		    {
		        name: "",
		        msg: "The last Keeper's breathe slips away like a dying flame. He is no more."
		    },

		    {
		        name: "",
		        msg: "Silence settles over the mountain."
		    },

		    {
		        name: "",
		        msg: "The kindling remains."
		    },

		    {
		        name: "",
		        msg: "Small. Frail. Barely enough to kindle a campfire, let alone hold back the darkness of an entire mountain."
		    },

		    {
		        name: "",
		        msg: "Yet it still burns."
		    },

		    {
		        name: "",
		        msg: "The woodsman places the old man's kindling on the cold stones of the empty brazier."
		    },

		    {
		        name: "Woodsman",
		        msg: "Let him rest.. We will have to find our own kindling from now on. They have served enough."
		    },

		    {
		        name: "",
		        msg: "The others nod in solemn agreement and together, they turn and go back down the mountain."
		    },

		    {
		        name: "",
		        msg: "The villages are lit once more. Bonfires bloom across the valley like stars fallen to earth. That light now carries a price. More hefty than many are willing to pay."
		    },

		    {
		        name: "",
		        msg: "The End."
		    }
		]
	],

    lamplighter : [

        [
            {
                name: "Lamplighter",
                msg: "Lamplighter Scene 1"
            }
        ]
    ]
};


// Narrative progression.
storyRoute = "woodsman";
storySceneIndex = 0;

show_debug_message("GAMEINFO CREATE END");
show_debug_message("storyRoute = " + storyRoute);
