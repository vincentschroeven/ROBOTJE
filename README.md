# Robotje

A browser platformer with a little blue robot. Six levels: Tuin, Zonsondergang, Lava Run, Ice Slide, Gravity Flip and a three-lap Race in a pilot cockpit. Play alone or with two on one screen, with keyboard or game controllers.

## Play

- Alone: arrows or A/D to walk, space/W/up to jump, F/K/Shift to shoot
- Two players: P1 = A/D, W or space, F · P2 = arrows, up, Enter or L
- Controllers: controller 1 is P1, controller 2 is P2 (A/B jump, X/Y/R shoot)
- M toggles sound

Your own levels: draw one in the level editor, copy it, and paste it under "Eigen level spelen".

## Files

- `index.html`: the whole game, no dependencies
- `robot.png`, `enemies.png`, `pilot.png`: sprite sheets
- `supabase.sql`: the highscore table

## Highscores

Top 10 by score and the fastest race times are stored in Supabase, in the table `robotje_scores`. Run `supabase.sql` once to create it. The project URL and the public anon key go at the top of the "highscores" section in `index.html`. Without them, or when Supabase can't be reached, scores are kept in the player's own browser.
