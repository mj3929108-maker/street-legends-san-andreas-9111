#include "aaa_combat_ik_physics.hpp"
#include <godot_cpp/core/class_db.hpp>
#include <algorithm>
#include <cmath>

using namespace godot;

void OmniCombatIKPhysics::_bind_methods() {
    ClassDB::bind_method(D_METHOD("set_concentration_dilation", "scale"), &OmniCombatIKPhysics::set_concentration_dilation);
    ClassDB::bind_method(D_METHOD("get_concentration_dilation"), &OmniCombatIKPhysics::get_concentration_dilation);
    ClassDB::bind_method(D_METHOD("compute_sector_lod_weight", "player_pos", "sector_center"), &OmniCombatIKPhysics::compute_sector_lod_weight);
    ClassDB::bind_method(D_METHOD("solve_ballistic_arrow", "velocity", "wind_vec", "delta"), &OmniCombatIKPhysics::solve_ballistic_arrow);
    ClassDB::bind_method(D_METHOD("compute_armor_tear_impulse", "hit_normal", "tear_rating"), &OmniCombatIKPhysics::compute_armor_tear_impulse);
}

OmniCombatIKPhysics::OmniCombatIKPhysics() {}
OmniCombatIKPhysics::~OmniCombatIKPhysics() {}

void OmniCombatIKPhysics::set_concentration_dilation(float scale) {
    concentration_dilation = std::clamp(scale, 0.25f, 1.0f);
}

float OmniCombatIKPhysics::get_concentration_dilation() const {
    return concentration_dilation;
}

float OmniCombatIKPhysics::compute_sector_lod_weight(const Vector3 &player_pos, const Vector3 &sector_center) const {
    const float dist = player_pos.distance_to(sector_center);
    return std::clamp(1.0f - (dist / lod_max_distance_m), 0.0f, 1.0f);
}

Vector3 OmniCombatIKPhysics::solve_ballistic_arrow(const Vector3 &velocity, const Vector3 &wind_vec, double delta) const {
    const float dt = static_cast<float>(delta);
    const Vector3 gravity(0.0f, -9.81f, 0.0f);
    const Vector3 drag = (wind_vec - velocity) * wind_drag_coeff;
    return velocity + (gravity + drag) * dt;
}

Vector3 OmniCombatIKPhysics::compute_armor_tear_impulse(const Vector3 &hit_normal, float tear_rating) const {
    Vector3 n = hit_normal.length_squared() > 0.0001f ? hit_normal.normalized() : Vector3(0.0f, 1.0f, 0.0f);
    return (n + Vector3(0.0f, 0.45f, 0.0f)).normalized() * std::clamp(tear_rating * 12.5f, 80.0f, 2400.0f);
}
