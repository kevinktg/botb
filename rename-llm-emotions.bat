@echo off
echo 🎭 Renaming LLM emotion pictures to proper format...
echo.

cd "D:\ART\.KTG\TEAM LLM - Copy"

echo 📁 Current directory: %CD%
echo.

echo 🤖 Renaming Grok pictures...
if exist "Grok - curious.jpeg" ren "Grok - curious.jpeg" "Grok-curious.jpeg"
if exist "Grok-nuetral.jpeg" ren "Grok-nuetral.jpeg" "Grok-neutral.jpeg"
if exist "Grok.jpeg" ren "Grok.jpeg" "Grok-default.jpeg"

echo.
echo 🧠 Renaming Claude pictures...
if exist "Claude (2).png" ren "Claude (2).png" "Claude-default.png"
if exist "Claude-back.png" ren "Claude-back.png" "Claude-back.png"
if exist "Claude-dissa.png" ren "Claude-dissa.png" "Claude-dissapointed.png"
if exist "Claude-excited.png" ren "Claude-excited.png" "Claude-excited.png"
if exist "Claude-happy.png" ren "Claude-happy.png" "Claude-happy.png"
if exist "Claude-sad.png" ren "Claude-sad.png" "Claude-sad.png"
if exist "Claude-sad2.png" ren "Claude-sad2.png" "Claude-sad2.png"
if exist "Claude-sadder.png" ren "Claude-sadder.png" "Claude-sadder.png"
if exist "Claude.png" ren "Claude.png" "Claude-default2.png"

echo.
echo 💎 Renaming Gemini pictures...
if exist "Gem-excited.png" ren "Gem-excited.png" "Gemini-excited.png"
if exist "Gem-sad.png" ren "Gem-sad.png" "Gemini-sad.png"
if exist "Gem-shocked.png" ren "Gem-shocked.png" "Gemini-shocked.png"
if exist "Gem.png" ren "Gem.png" "Gemini-default.png"

echo.
echo 💬 Renaming Chat pictures...
if exist "Chat-angry.jpeg" ren "Chat-angry.jpeg" "ChatGPT-angry.jpeg"
if exist "Chat-cheek.jpeg" ren "Chat-cheek.jpeg" "ChatGPT-cheeky.jpeg"
if exist "Chat-happy.jpeg" ren "Chat-happy.jpeg" "ChatGPT-happy.jpeg"
if exist "Chat-happy.png" ren "Chat-happy.png" "ChatGPT-happy2.png"
if exist "Chat-left.png" ren "Chat-left.png" "ChatGPT-left.png"
if exist "Chat-sad.jpeg" ren "Chat-sad.jpeg" "ChatGPT-sad.jpeg"

echo.
echo 🎯 Renaming Qwen pictures...
if exist "a_robot_chibi_pixar-meets-cyberpunk_caricature_of_qwen_alibabas_ai__glowing_purple_qwens_logo_on_ch_7v4s425z78xeawtsz3ot_0.png" ren "a_robot_chibi_pixar-meets-cyberpunk_caricature_of_qwen_alibabas_ai__glowing_purple_qwens_logo_on_ch_7v4s425z78xeawtsz3ot_0.png" "Qwen-default.png"
if exist "a_robot_chibi_pixar-meets-cyberpunk_caricature_of_qwen_alibabas_ai__glowing_purple_qwens_logo_on_ch_qe0lbr81tm8l6ya2cgw9_1.png" ren "a_robot_chibi_pixar-meets-cyberpunk_caricature_of_qwen_alibabas_ai__glowing_purple_qwens_logo_on_ch_qe0lbr81tm8l6ya2cgw9_1.png" "Qwen-default2.png"

echo.
echo 🔍 Renaming Perplexity pictures...
if exist "make_this_caricature_of_perplexity_look_at_the_camera_and_smile__5jdhj9e2ehtx4oe30c37_0.jpeg" ren "make_this_caricature_of_perplexity_look_at_the_camera_and_smile__5jdhj9e2ehtx4oe30c37_0.jpeg" "Perplexity-smile.jpeg"

echo.
echo 🧠 Renaming Kimi pictures...
if exist "KIMI.png" ren "KIMI.png" "Kimi-default.png"

echo.
echo ✅ LLM emotion pictures renamed to proper format!
echo.
echo 📋 New naming convention:
echo   - LLM-emotion.extension
echo   - Examples: Grok-curious.jpeg, Claude-excited.png, Gemini-sad.png
echo.
pause



