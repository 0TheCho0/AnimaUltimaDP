# ============================================================
# Macro: Update Test Dummy text_display with hit damage
# ============================================================
$data modify entity @s text set value [{text:"Daño: ",color:"red",bold:true},{text:"$(dmg_whole).$(dmg_pad)$(dmg_dec)",color:"white",bold:false},{text:"\nTotal: $(tot_whole).$(tot_pad)$(tot_dec)",color:"gray",bold:false}]