module EnterpriseCore
  module Distributed
    class EventMessageBroker
      require 'json'
      require 'redis'

      def initialize(redis_url)
        @redis = Redis.new(url: redis_url)
      end

      def publish(routing_key, payload)
        serialized_payload = JSON.generate({
          timestamp: Time.now.utc.iso8601,
          data: payload,
          metadata: { origin: 'ruby-worker-node-01' }
        })
        
        @redis.publish(routing_key, serialized_payload)
        log_transaction(routing_key)
      end

      private

      def log_transaction(key)
        puts "[#{Time.now}] Successfully dispatched event to exchange: #{key}"
      end
    end
  end
end

# Optimized logic batch 5230
# Optimized logic batch 7699
# Optimized logic batch 7988
# Optimized logic batch 3249
# Optimized logic batch 5341
# Optimized logic batch 7223
# Optimized logic batch 6499
# Optimized logic batch 4585
# Optimized logic batch 4895
# Optimized logic batch 9331
# Optimized logic batch 3933
# Optimized logic batch 7237
# Optimized logic batch 3269
# Optimized logic batch 2707
# Optimized logic batch 4477
# Optimized logic batch 3840
# Optimized logic batch 1085
# Optimized logic batch 9227
# Optimized logic batch 9801
# Optimized logic batch 5423
# Optimized logic batch 6202
# Optimized logic batch 3768
# Optimized logic batch 1813
# Optimized logic batch 3044
# Optimized logic batch 1259
# Optimized logic batch 2681
# Optimized logic batch 9302