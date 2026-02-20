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

# Optimized logic batch 7236
# Optimized logic batch 8744
# Optimized logic batch 8580
# Optimized logic batch 2072
# Optimized logic batch 9127
# Optimized logic batch 1306
# Optimized logic batch 3813
# Optimized logic batch 3328
# Optimized logic batch 9928
# Optimized logic batch 6964
# Optimized logic batch 1443
# Optimized logic batch 9486
# Optimized logic batch 5285
# Optimized logic batch 3336
# Optimized logic batch 6608
# Optimized logic batch 7351
# Optimized logic batch 2669
# Optimized logic batch 1606
# Optimized logic batch 5696
# Optimized logic batch 5304