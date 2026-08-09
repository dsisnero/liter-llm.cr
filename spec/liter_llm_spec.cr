require "./spec_helper"

describe LiterLlm do
  it "creates a client (proves the FFI library loads)" do
    client = LiterLlm.create_client("test-key", nil, 60_u64, 0_u32, nil)
    client.should_not be_nil
  end
end
