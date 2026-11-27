#!/bin/bash
# CPU and memory usage for the tint2 panel.
# Uses only bash builtins (no external commands except sleep) to keep it light.

ICON_CPU=$'\xef\x8b\x9b'        # nf-fa-microchip
ICON_MEM=$'\xf3\xb0\x98\x9a'    # nf-md-cpu_64_bit

# CPU: compare /proc/stat over 1 second
read -r _ u1 n1 s1 i1 w1 q1 sq1 st1 _ < /proc/stat
sleep 1
read -r _ u2 n2 s2 i2 w2 q2 sq2 st2 _ < /proc/stat
busy=$(( (u2 + n2 + s2 + q2 + sq2 + st2) - (u1 + n1 + s1 + q1 + sq1 + st1) ))
idle=$(( (i2 + w2) - (i1 + w1) ))
total=$(( busy + idle ))
cpu=$(( total > 0 ? 100 * busy / total : 0 ))

# Memory: used (= total - available) / total, in GiB with one decimal
while read -r key value _; do
    case $key in
        MemTotal:)     mem_total=$value ;;
        MemAvailable:) mem_avail=$value; break ;;
    esac
done < /proc/meminfo
gib() { local t=$(( ($1 * 10 + 524288) / 1048576 )); printf '%d.%d' $(( t / 10 )) $(( t % 10 )); }  # rounded like %.1f

printf '%s%3d%%  %s %4s GiB / %s GiB\n' "$ICON_CPU" "$cpu" "$ICON_MEM" "$(gib $(( mem_total - mem_avail )))" "$(gib "$mem_total")"
