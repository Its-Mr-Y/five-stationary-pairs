module

public import PlanReader

/-! Exact dyadic coverage of the two ordinary trees and eight corner trees.
The slope choices remain suggestions until the sign test at each leaf is proved. -/

@[expose] public section
namespace FivePairs.Cover

set_option maxRecDepth 8192
set_option maxHeartbeats 8000000

def ordinary0 : Plan := ordinary_tree% 0

def ordinary1 : Plan := ordinary_tree% 1

def corner0 : Plan := corner_tree% 0

def corner1 : Plan := corner_tree% 1

def corner2 : Plan := corner_tree% 2

def corner3 : Plan := corner_tree% 3

def corner4 : Plan := corner_tree% 4

def corner5 : Plan := corner_tree% 5

def corner6 : Plan := corner_tree% 6

def corner7 : Plan := corner_tree% 7

theorem check_ordinary0 : Plan.check false unitBox ordinary0 = true := by decide +kernel

theorem check_ordinary1 : Plan.check false unitBox ordinary1 = true := by decide +kernel

theorem check_corner0 : Plan.check true unitBox corner0 = true := by decide +kernel

theorem check_corner1 : Plan.check true unitBox corner1 = true := by decide +kernel

theorem check_corner2 : Plan.check true unitBox corner2 = true := by decide +kernel

theorem check_corner3 : Plan.check true unitBox corner3 = true := by decide +kernel

theorem check_corner4 : Plan.check true unitBox corner4 = true := by decide +kernel

theorem check_corner5 : Plan.check true unitBox corner5 = true := by decide +kernel

theorem check_corner6 : Plan.check true unitBox corner6 = true := by decide +kernel

theorem check_corner7 : Plan.check true unitBox corner7 = true := by decide +kernel

theorem ordinary_count : ordinary0.count + ordinary1.count = 10040 := by decide +kernel
theorem corner_count : corner0.count + corner1.count + corner2.count + corner3.count +
    corner4.count + corner5.count + corner6.count + corner7.count = 17954 := by decide +kernel

#print axioms FivePairs.Cover.check_ordinary0
#print axioms FivePairs.Cover.check_corner2
#print axioms FivePairs.Cover.ordinary_count
#print axioms FivePairs.Cover.corner_count

end FivePairs.Cover
