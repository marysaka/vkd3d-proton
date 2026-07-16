void main(uint id : SV_VertexID, out float4 position : SV_Position,
        out float2 attr : ATTR, out centroid float2 ref : REF)
{
    float2 coords = float2((id << 1) & 2, id & 2);
    position = float4(coords * float2(2, -2) + float2(-1, 1), 0, 1);
    attr = position.xy;
    ref = -position.xy;
}