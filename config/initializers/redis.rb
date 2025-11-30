require "redis"

redis_config = Rails.application.config_for(:redis)
$redis = Redis.new(url: redis_config["url"])

begin
    $redis.ping
    Redis.logger.info "Connected to Redis"
rescue => e
    Rails.logger.error "Redis connection failed: #{e.message}"
end
