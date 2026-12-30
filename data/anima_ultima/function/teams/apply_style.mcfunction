# ============================================================
# Macro: Apply team displayName, color and suffix (abbr after player name)
# Expects: {id, name, abbr, color}
# ============================================================
$team modify $(id) displayName {text:"$(name)",color:"$(color)"}
$team modify $(id) color $(color)
$team modify $(id) prefix ""
$team modify $(id) suffix [{text:" [$(abbr)]",color:"$(color)",bold:true}]