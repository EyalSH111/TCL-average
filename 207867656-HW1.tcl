# =====================================================
# EX_1 – Running Average and File Analysis
# Student: **** | ID: ****
# =====================================================

# ----------- PART 1: Running Average -----------

# Personal details
set id ***** #need to write some id
set name "****" # need to write some name

# Open output file for writing
set filename "${id}.part1"
set fp [open $filename "w"]

# Write file header
puts $fp "# EX_1 $name $id"

# Initialize random seed based on ID
expr {srand($id)}

# Generate N (number of runs) between 10 and 20
set N [expr {10 + int(rand()*11)}]
puts $fp "Number of runs: N = $N\n"

# Main loop for each run
for {set run 1} {$run <= $N} {incr run} {
    puts $fp "Run Number: $run"
    puts $fp "-------------"

    # Generate M (number of random values) between 5 and 30
    set M [expr {5 + int(rand()*26)}]
    puts $fp "M = $M"

    set sum 0
    set maxVal 0

    # Generate M random numbers and write them to file
    for {set i 0} {$i < $M} {incr i} {
        set num [expr {int(rand()*$id)}]
        puts $fp $num
        set sum [expr {$sum + $num}]
        if {$num > $maxVal} {
            set maxVal $num
        }
    }

    # Calculate average
    set avg [expr {$sum / double($M)}]
    puts $fp "Average = $avg\n"
}
close $fp


# ----------- PART 2: Parse and Analyze -----------

# Open the first file for reading
set in_filename "${id}.part1"
set fp_in [open $in_filename "r"]
set lines [split [read $fp_in] "\n"]
close $fp_in

# Create a list to store [run avg max]
set results {}
set run_num 0
set max_val 0
set avg_val 0

foreach line $lines {
    # Detect run number
    if {[regexp {Run Number: ([0-9]+)} $line -> rn]} {
        set run_num $rn
        set max_val 0

    } elseif {[regexp {^([0-9]+)$} $line -> num]} {
        if {$num > $max_val} {
            set max_val $num
        }

    } elseif {[regexp {Average = ([0-9\.]+)} $line -> avg]} {
        set avg_val $avg
        lappend results [list $run_num $avg_val $max_val]
    }
}

# Sort results by average (ascending)
set sorted_results [lsort -real -index 1 $results]

# Open second file for writing the analysis
set out_filename "${id}.part2"
set fp_out [open $out_filename "w"]

# Write header and table
puts $fp_out "# EX_1 $name $id"
puts $fp_out "Run Number   Average    Maximum"
puts $fp_out "------------  -------    -------"

foreach r $sorted_results {
    foreach {rnum ravg rmax} $r {}
    puts $fp_out "$rnum   $ravg  $rmax"
}

close $fp_out

