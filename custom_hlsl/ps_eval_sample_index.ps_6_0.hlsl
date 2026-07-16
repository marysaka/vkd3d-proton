float4 main(float4 p : SV_Position, float2 attr : ATTR,
            sample float2 ref : REF, uint sample_id : SV_SampleIndex) : SV_Target
{
    return float4(EvaluateAttributeAtSample(attr, sample_id) - ref, 0, 1);
}
