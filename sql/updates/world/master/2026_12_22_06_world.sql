-- Mardum, the demon hunter's start: two conversations had every line starting at once, so they played over each other.
-- - 705 (the talking head of the opening scene): its two lines, and their camera.
-- - The Invasion Begins (40077): conversation 922 had every line starting at once, so Kayn's and Kor'vas' lines played
-- over each other and the Illidari leapt down at a guessed moment. Line start times as sniffed (build 25383); the
-- script now starts the leap with line 2288.
DELETE FROM `conversation_line_template` WHERE `Id` IN (1683, 1684, 2529, 2287, 2288, 2289);
INSERT INTO `conversation_line_template` (`Id`, `StartTime`, `UiCameraID`, `ActorIdx`, `Flags`, `VerifiedBuild`) VALUES
(1683, 0, 296, 0, 0, 25383),
(1684, 6896, 296, 0, 0, 25383),
(2529, 0, 0, 0, 0, 25383),
(2287, 500, 0, 1, 0, 25383),
(2288, 5828, 0, 1, 0, 25383),
(2289, 12684, 0, 2, 0, 25383);
