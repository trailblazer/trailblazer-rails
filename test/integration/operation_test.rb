require "test_helper"

class OperationIntegrationTest < Minitest::Spec
  it "allows macros in macros" do
    class MyTransaction
      def self.call(*args, **options)
        yield *args, **options
      end
    end

    my_operation = Class.new(Trailblazer::Operation) do
      step Wrap(MyTransaction) {
        step Rescue() {
          step :a
        }
      }

      def a(ctx, seq:, **)
        ctx[:seq] = [*seq, :a]
      end
    end

    result = my_operation.(seq: [1])
    assert_equal result.success?, true
    assert_equal result[:seq], [1, :a]
  end
end
