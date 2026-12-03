require 'mkmf'

dir_config('libdeflate')

unless arg_config('--use-system-libraries', !!ENV['LIBDEFLATE_USE_SYSTEM_LIBRARIES'])
  require 'mini_portile2'
  recipe = MiniPortileCMake.new('libdeflate', '1.27')
  recipe.files << {
    url: 'https://github.com/ebiggers/libdeflate/archive/refs/tags/v1.27.tar.gz',
    sha256: 'ba2050017be82bac2b18b0bb0e27f1991fc2365cbe5ad5582e05371c617ab1cb',
  }
  recipe.configure_options << %w[
    -DCMAKE_POSITION_INDEPENDENT_CODE=ON
    -DLIBDEFLATE_BUILD_GZIP=OFF
    -DLIBDEFLATE_BUILD_SHARED_LIB=OFF
  ]
  recipe.cook
  abort 'libdeflate.h not found' unless find_header('libdeflate.h', "#{recipe.path}/include")
  abort 'libdeflate not found' unless find_library('deflate', 'libdeflate_alloc_compressor', "#{recipe.path}/lib")
else
  abort 'libdeflate.h not found' unless find_header('libdeflate.h')
  abort 'libdeflate not found' unless find_library('deflate', 'libdeflate_alloc_compressor')
end

create_makefile('libdeflate/libdeflate_ext')
