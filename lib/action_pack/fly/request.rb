module ActionPack
  module Fly
    module Request
      def remote_ip
        remote_ip_fly || super
      end

      private

      def remote_ip_fly
        @env["Fly-Client-IP"]
      end
    end
  end
end

ActionDispatch::Request.class_eval { prepend ActionPack::Fly::Request }
