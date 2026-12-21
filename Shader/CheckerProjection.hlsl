#ifndef CHECKERPROJECTION_INCLUDED
#define CHECKERPROJECTION_INCLUDED

void CheckerUV_float(
    float3 PositionWS,
    float3 NormalOS,
    float CellSize,
    out float2 UV
)
{
    float3 axisX = normalize(float3(
        unity_ObjectToWorld._m00,
        unity_ObjectToWorld._m10,
        unity_ObjectToWorld._m20
    ));

    float3 axisY = normalize(float3(
        unity_ObjectToWorld._m01,
        unity_ObjectToWorld._m11,
        unity_ObjectToWorld._m21
    ));

    float3 axisZ = normalize(float3(
        unity_ObjectToWorld._m02,
        unity_ObjectToWorld._m12,
        unity_ObjectToWorld._m22
    ));

    float3 origin = float3(
        unity_ObjectToWorld._m03,
        unity_ObjectToWorld._m13,
        unity_ObjectToWorld._m23
    );

    float3 delta = PositionWS - origin;

    float3 p = float3(
        dot(delta, axisX),
        dot(delta, axisY),
        dot(delta, axisZ)
    );

    float3 n = abs(normalize(NormalOS));

    if (n.x >= n.y && n.x >= n.z)
    {
        UV = p.zy / (2.0 * max(CellSize, 0.0001));
    }
    else if (n.y >= n.x && n.y >= n.z)
    {
        UV = p.xz / (2.0 * max(CellSize, 0.0001));
    }
    else
    {
        UV = p.xy / (2.0 * max(CellSize, 0.0001));
    }
}

#endif