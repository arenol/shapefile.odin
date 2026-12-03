package shp

import "core:os"
import "core:io"
import "core:fmt"

@(private)
ShxIndex :: struct {
    offset : i32be,
    len : i32be
}

@(private)
ShxReadHeader :: proc( handle :^ShpHandle) -> os.Error
{
    // using handle
    _, err := os.read_ptr( handle.shxHandle, rawptr(&handle.shpHeader), size_of(handle.shpHeader))
    return err
}

@(private)
ShxWriteHeader :: proc( handle :^ShpHandle) -> os.Error
{
	// using handle

	assert( handle.fileMode == ShpFileMode.write)


	fileSize, err := os.file_size( handle.shxHandle)
	if err != nil { return err }
    
	handle.shpHeader.fileLen = i32be(fileSize / 2)  // in 16-bit words

    curPos : i64
	curPos, err = os.seek( handle.shxHandle, 0, io.Seek_From.Current)
	assert( err == nil)

	os.seek( handle.shxHandle, 0, io.Seek_From.Start)
	_, err = os.write_ptr( handle.shxHandle, rawptr( &handle.shpHeader), size_of(handle.shpHeader))
    return err
}

