#
#    Copyright (C) 2026 University of Tsukuba
#
#    File:          /vivado/init-shell-project.tcl
#    Project:       cw310-shell
#    Author:        Takuya Kojima in University of Tsukuba (tkojima@lila.cs.tsukuba.ac.jp)
#    Created Date:  20-10-2026 11:37:13
#    Last Modified: 20-10-2026 13:15:40
#

# Vivado -source entry point.
source [file join [file dirname [file normalize [info script]]] create-shell-project.tcl]

set project_name "proj_shell"
set project_dir ""
set enable_mig 0

set script_file [file tail [info script]]

# Help information for this script
proc print_help {} {
	variable script_file
	puts "\nDescription:"
	puts "This script creates a template Vivado project for CW310 Bergen Board"
	puts "This offers two types of project creation: one with MIG and one without MIG."
	puts "Syntax:"
	puts "$script_file"
	puts "$script_file -tclargs \[--project-dir <path>\]"
	puts "$script_file -tclargs \[--project-name <name>\]"
	puts "$script_file -tclargs \[--with-mig\]"
	puts "$script_file -tclargs \[--help\]\n"
	puts "Usage:"
	puts "Name                   Description"
	puts "-------------------------------------------------------------------------"
	puts "\[--project-dir <path>\] Specify the directory where the project will be"
	puts "                         created. Default is the project name."
	puts "\[--project-name <name>\] Create project with the specified name. Default"
	puts "                          name is \"proj_shell\"."
	puts "\[--with-mig\]           Create project with MIG. Default is without MIG."
	puts "\[--help\]               Print help information for this script"
	puts "-------------------------------------------------------------------------\n"
	exit 0
}

# arg parser
if { $::argc > 0 } {
	for {set i 0} {$i < $::argc} {incr i} {
		set option [string trim [lindex $::argv $i]]
		switch -regexp -- $option {
			"--project-dir"  { incr i; set project_dir [lindex $::argv $i] }
			"--project-name" { incr i; set project_name [lindex $::argv $i] }
			"--with-mig"	   { set enable_mig 1 }
			"--help"         { print_help }
			default {
				if { [regexp {^-} $option] } {
					puts "ERROR: Unknown option '$option' specified, please type '$script_file -tclargs --help' for usage info.\n"
					return 1
				}
			}
		}
	}
}

::cw310_shell::create_shell_project $project_name $project_dir $enable_mig
