# ============================================================
# Macro: Update Test Dummy text_display with DPS after 5s idle
# ============================================================
$data modify entity @s text set value [{text:"DPS: ",color:"gold",bold:true},{text:"$(dps_whole).$(dps_pad)$(dps_dec)",color:"yellow",bold:false},{text:"\nTotal: $(tot_whole).$(tot_pad)$(tot_dec)",color:"gray",bold:false}]