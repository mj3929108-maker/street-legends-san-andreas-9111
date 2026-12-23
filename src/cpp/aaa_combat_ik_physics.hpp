#ifndef OMNI_AAA_COMBAT_IK_PHYSICS_HPP
#define OMNI_AAA_COMBAT_IK_PHYSICS_HPP

#include <godot_cpp/classes/node3d.hpp>
#include <godot_cpp/variant/vector3.hpp>

namespace godot {

class OmniCombatIKPhysics : public Node3D {
    GDCLASS(OmniCombatIKPhysics, Node3D)

private:
    float concentration_dilation = 1.0f;
    float wind_drag_coeff = 0.018f;
    float lod_max_distance_m = 650.0f;

protected:
    static void _bind_methods();

public:
    OmniCombatIKPhysics();
    ~OmniCombatIKPhysics();

    void set_concentration_dilation(float scale);
    float get_concentration_dilation() const;
    float compute_sector_lod_weight(const Vector3 &player_pos, const Vector3 &sector_center) const;
    Vector3 solve_ballistic_arrow(const Vector3 &velocity, const Vector3 &wind_vec, double delta) const;
    Vector3 compute_armor_tear_impulse(const Vector3 &hit_normal, float tear_rating) const;
};

} // namespace godot

#endif
