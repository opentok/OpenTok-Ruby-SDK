require "opentok/client"

# An object that lets you work with Audio Connector WebSocket connections.
module OpenTok
  class WebSocket
    # Starts an Audio Connector WebSocket connection to send audio from a Vonage Video API session to a WebSocket URI.
    # See the {https://tokbox.com/developer/guides/audio-connector/ OpenTok Audio Connector developer guide}.
    #
    # @example
    #    opts = {
    #      "streams" => ["STREAMID1", "STREAMID2"],
    #      "headers" => {
    #        "key1" => "val1",
    #        "key2" => "val2"
    #      }
    #    }
    #    response = opentok.websocket.connect(SESSIONID, TOKEN, "ws://service.com/wsendpoint", opts)
    #
    # @param [String] session_id (required) The OpenTok session ID that includes the OpenTok streams you want to include in
    #       the WebSocket stream.
    # @param [String] token (required) The OpenTok token to be used for the Audio Connector connection to the. OpenTok session.
    # @param [String] websocket_uri (required) A publicly reachable WebSocket URI to be used for the destination of the audio
    #       stream (such as "wss://service.com/ws-endpoint").
    # @param [Hash] opts (optional) A hash defining options for the Audio Connector WebSocket connection. For example:
    # @option opts [Array] :streams (optional) An array of stream IDs for the OpenTok streams you want to include in the WebSocket stream.
    #       If you omit this property, all streams in the session will be included.
    # @option opts [Hash] :headers (optional) A hash of key-value pairs of headers to be sent to your WebSocket server with each message,
    #        with a maximum length of 512 bytes.
    # @option opts [Boolean] :bidirectional (optional) Whether the WebSocket connection should be bidirectional.
    # @option opts [String] :subscription_mode (optional) Controls which streams the WebSocket subscribes to. "selected" subscribes to the streams in the request, "all" subscribes to every stream and ignores the streams collection, and "none" subscribes to no streams. With "selected", a missing or empty streams collection behaves like "none"; "none" requires a bidirectional connection. If omitted, the API uses the legacy streams behavior.
    # @option opts [Integer] :audio_rate (optional) A number representing the audio sampling rate in Hz for the WebSocket stream.
    #   - Must be one of: 8000, 16000, 24000
    # @option opts [Hash] :audio_transport (optional) A hash that configures how audio is serialized on the WebSocket wire. By default, audio is sent as raw binary PCM 16-bit frames.
    # @option opts[:audio_transport] [String] :transport (optional) The transport type for the audio data. Must be one of: "json", "binary".
    # @option opts[:audio_transport] [String] :encoding (optional) The encoding type for the audio data. Required when transport is "json". Must be one of: "base64".
    # @option opts[:audio_transport] [String] :audio_field (optional) The JSON key for the outbound audio data. The default value is "audio".
    # @option opts[:audio_transport] [String] :receive_audio_field (optional) The JSON key for inbound audio data (when bidirectional is enabled). Defaults to the same value as `audio_field`.
    # @option opts[:audio_transport] [Hash] :static_fields (optional) An optional hash of extra key-value pairs included in every outbound JSON audio message.
    def connect(session_id, token, websocket_uri, opts  = {})
      response = @client.connect_websocket(session_id, token, websocket_uri, opts)
    end

    def initialize(client)
      @client = client
    end
  end
end
