local blockPenalties = {
	"injury/broken_arm_injury" : 75,
	"injury/cut_arm_sinew_injury" : 50,
	"injury/fractured_elbow_injury" : 30,
	"injury/split_shoulder_injury" : 60,
	"injury/crushed_finger_injury" : 15,
	"injury_permanent/missing_finger_injury" : 10,
	"injury_permanent/broken_elbow_joint_injury" : 25
};

foreach (script, penalty in blockPenalties)
{
	local isTemporary = script.find("injury/") == 0;
	local blockMult = (100 - penalty) / 100.0;
	local blockText = "[color=%negative%]-" + penalty + "%[/color]";
	::TLW.HooksMod.hook("scripts/skills/" + script, function (q) {
		q.onUpdate = @(__original) function (_properties)
		{
			__original(_properties);
			if (isTemporary && (!_properties.IsAffectedByInjuries || this.m.IsFresh && !_properties.IsAffectedByFreshInjuries))
			{
				return;
			}
			_properties.BlockMult *= blockMult;
		}

		q.addTooltipHint = @(__original) function (_tooltip)
		{
			_tooltip.push({
				id = 14,
				type = "text",
				icon = "ui/icons/block.png",
				text = blockText + " Block"
			});
			return __original(_tooltip);
		}

		q.getActorHoverTooltip = @(__original) function (_activeEntity, _stacks = 1)
		{
			return __original(_activeEntity, _stacks) + ", " + blockText + " " + ::Legends.Text.inlineIcons("block");
		}
	});
}
