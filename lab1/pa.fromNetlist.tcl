
# PlanAhead Launch Script for Post-Synthesis pin planning, created by Project Navigator

create_project -name lab1 -dir "F:/Donot Delete/Raiz/lab1_activity_final/lab1/planAhead_run_1" -part xc6slx45fgg484-3
set_property design_mode GateLvl [get_property srcset [current_run -impl]]
set_property edif_top_file "F:/Donot Delete/Raiz/lab1_activity_final/lab1/system_top.ngc" [ get_property srcset [ current_run ] ]
add_files -norecurse { {F:/Donot Delete/Raiz/lab1_activity_final/lab1} {ipcore_dir} }
add_files [list {ipcore_dir/mbram_model.ncf}] -fileset [get_property constrset [current_run]]
set_param project.pinAheadLayout  yes
set_property target_constrs_file "system_top.ucf" [current_fileset -constrset]
add_files [list {system_top.ucf}] -fileset [get_property constrset [current_run]]
link_design
