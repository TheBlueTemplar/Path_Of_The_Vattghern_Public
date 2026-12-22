// Defining new entity actor ID
::Const.AI.Agent.ID.SwordGhost <- "agent.sword_ghost";
::Const.AI.Agent.ID.ArmorGhost <- "agent.armor_ghost";
::Const.AI.Agent.ID.PovSeer <- "agent.pov_seer";
::Const.AI.Agent.ID.PovGunnerHybrid <- "agent.pov_gunner_hybrid";
::Const.AI.Agent.ID.PovBrigandBrawler <- "agent.pov_brigand_brawler";
::Const.AI.Agent.ID.PovRogueVattghern <- "agent.pov_rogue_vattghern";

::Const.AI.Agent.ID.PovPunchMonk <- "agent.pov_punch_monk";

// Adding new skillz
local count = ::Const.AI.Behavior.ID.COUNT;
::Const.AI.Behavior.ID.PovKnockBack <- count++;
::Const.AI.Behavior.ID.PovGruesomeFeast <- count++;
::Const.AI.Behavior.ID.COUNT = count;

::Const.AI.Behavior.Name.extend([
	"PovKnockBack",
	"PovGruesomeFeast",
]);

::Const.AI.Behavior.Order.PovKnockBack <- 32;
::Const.AI.Behavior.Order.PovGruesomeFeast <- 50;

::Const.AI.Behavior.Score.PovKnockBack <- 150;
::Const.AI.Behavior.Score.PovGruesomeFeast <- 500;
