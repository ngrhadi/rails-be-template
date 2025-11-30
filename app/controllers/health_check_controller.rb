class HealthCheckController < ApplicationController
    def show
      # health check sederhana, misal cuma menampilkan "UP"
      render plain: "UP", status: :ok
    end

    def index
        db_status = check_database
        redis_status = check_redis

        render json: {
            status: 'ok',
            timestamp: Time.current,
            database: db_status,
            redis: redis_status
        }, status: :ok
    end

    private

    def check_database
        ActiveRecord::Base.connection_pool.with_connection do |conn|
        conn.execute("SELECT 1")
        end
        Rails.logger.info("[DB_PRIMARY] connected")
        'connected'
    rescue => e
        Rails.logger.error "[DB_PRIMARY] disconnected: #{e.class} - #{e.message}"
        'disconnected'
    end

    def check_redis
        status = $redis.ping == "PONG" ? 'connected' : 'disconnected'
        Rails.logger.info("[REDIS] connected")
        status
    rescue => e
        Rails.logger.error "[REDIS] disconnected: #{e.class} - #{e.message}"
        'disconnected'
    end
end
