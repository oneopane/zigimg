const std = @import("std");
const io = @import("io.zig");

const DEFAULT_BUFFER_SIZE = 8 * 1024;

// BufferedStreamSourceReader that wraps io.ReadStream
pub fn BufferedStreamSourceReader(comptime buffer_size: usize) type {
    return struct {
        stream: *io.ReadStream,

        const Self = @This();

        pub const Reader = *std.Io.Reader;

        pub fn init(stream: *io.ReadStream) Self {
            return .{ .stream = stream };
        }

        pub fn reader(self: *Self) Reader {
            return self.stream.reader();
        }

        pub fn seekTo(self: *Self, pos: u64) !void {
            return self.stream.seekTo(pos);
        }

        pub fn seekBy(self: *Self, amt: i64) !void {
            return self.stream.seekBy(amt);
        }

        pub fn getPos(self: *Self) u64 {
            return self.stream.getPos();
        }

        pub fn getEndPos(self: *Self) !u64 {
            return self.stream.getEndPos();
        }
    };
}

// BufferedStreamSourceWriter that wraps io.WriteStream
pub fn BufferedStreamSourceWriter(comptime buffer_size: usize) type {
    return struct {
        stream: *io.WriteStream,

        const Self = @This();

        pub const Writer = *std.Io.Writer;

        pub fn init(stream: *io.WriteStream) Self {
            return .{ .stream = stream };
        }

        pub fn writer(self: *Self) Writer {
            return self.stream.writer();
        }

        pub fn seekTo(self: *Self, pos: u64) !void {
            return self.stream.seekTo(pos);
        }

        pub fn getPos(self: *Self) u64 {
            return self.stream.getPos();
        }

        pub fn flush(self: *Self) !void {
            return self.stream.flush();
        }
    };
}

pub const DefaultBufferedStreamSourceReader = BufferedStreamSourceReader(DEFAULT_BUFFER_SIZE);
pub const DefaultBufferedStreamSourceWriter = BufferedStreamSourceWriter(DEFAULT_BUFFER_SIZE);

// Factory functions to create buffered readers/writers from io streams
pub fn bufferedStreamSourceReader(stream: *io.ReadStream) DefaultBufferedStreamSourceReader {
    return DefaultBufferedStreamSourceReader.init(stream);
}

pub fn bufferedStreamSourceWriter(stream: *io.WriteStream) DefaultBufferedStreamSourceWriter {
    return DefaultBufferedStreamSourceWriter.init(stream);
}

pub fn bufferedStreamSourceReaderWithSize(comptime buffer_size: usize, stream: *io.ReadStream) BufferedStreamSourceReader(buffer_size) {
    return BufferedStreamSourceReader(buffer_size).init(stream);
}

pub fn bufferedStreamSourceWriterWithSize(comptime buffer_size: usize, stream: *io.WriteStream) BufferedStreamSourceWriter(buffer_size) {
    return BufferedStreamSourceWriter(buffer_size).init(stream);
}