package external;

class Native
{
	/**
	 * Attempts to retrieve the actual task memory used by the application
	 * 
	 * Will fallback on `0.0` if it is not supported.
	 */
	public static function getTaskMemory():Float
	{
		#if cpp
		// size_t can't convert to Dynamic on macOS clang; cast to double explicitly
		return untyped __cpp__('(double)({0})', external.memory.Memory.getCurrentUsage());
		#else
		return 0.0;
		#end
	}
}
