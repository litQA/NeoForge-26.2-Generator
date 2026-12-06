private static boolean canExtractEnergy(LevelAccessor level, BlockPos pos, Direction direction) {
	if (level instanceof ILevelExtension levelExtension) {
		if (levelExtension.getCapability(net.neoforged.neoforge.capabilities.Capabilities.Energy.BLOCK, pos, direction) instanceof EnergyHandler energyHandler)
			return energyHandler.getCapacityAsLong() > 0;
	}
	return false;
}