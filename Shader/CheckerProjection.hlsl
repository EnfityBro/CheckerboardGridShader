#ifndef CHECKERPROJECTION_INCLUDED
#define CHECKERPROJECTION_INCLUDED

void CheckerUV_float(
    float3 PositionWS,
    float3 NormalOS,
    float CellSize,
    out float2 UV
)
{
    // URP-compatible object-to-world matrix
    float4x4 objectToWorld = GetObjectToWorldMatrix();
    
    // Object axes in world space
    float3 axisX = normalize(float3(
        objectToWorld._m00,
        objectToWorld._m10,
        objectToWorld._m20
    ));

    float3 axisY = normalize(float3(
        objectToWorld._m01,
        objectToWorld._m11,
        objectToWorld._m21
    ));

    float3 axisZ = normalize(float3(
        objectToWorld._m02,
        objectToWorld._m12,
        objectToWorld._m22
    ));

    // Object world position
    float3 origin = float3(
        objectToWorld._m03,
        objectToWorld._m13,
        objectToWorld._m23
    );

    // World position relative to object origin
    float3 delta = PositionWS - origin;

    // Convert to object-aligned coordinates
    // while preserving world-space distances
    float3 p = float3(
        dot(delta, axisX),
        dot(delta, axisY),
        dot(delta, axisZ)
    );

    float3 n = abs(normalize(NormalOS));
    float safeCellSize = max(CellSize, 0.0001);

    // Hard projection
    if (n.x >= n.y && n.x >= n.z)
    {
        UV = p.zy / (2.0 * safeCellSize);
    }
    else if (n.y >= n.x && n.y >= n.z)
    {
        UV = p.xz / (2.0 * safeCellSize);
    }
    else
    {
        UV = p.xy / (2.0 * safeCellSize);
    }
}

#endif