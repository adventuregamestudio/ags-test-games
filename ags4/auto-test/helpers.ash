// Misc Helper utilities

struct GameTimer
{
  int GameTicks;
};

import GameTimer GT;

struct TestHelpers
{
  /// Hides all room objects and characters
  import static void HideRoomObjects();
  /// Hides all GUIs
  import static void HideGUIs();
  /// Hides all GUI controls
  import static void HideGUIControls(GUI* g);
  /// Locks mouse cursor at certain position.
  /// Necessary for the test which require cursor hovering certain elements
  import static void LockCursorAt(int x, int y);
  /// Resets primary camera to 0,0 and room bg size, 
  /// resets primary viewport to full screen.
  import static void ResetCameraAndViewport();
};

import void LoseAllInventory(this Character*);
import String SafeGetItemAt(this ListBox*, int index);
