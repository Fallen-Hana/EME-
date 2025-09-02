module.exports = {
	devServer: {
		port:2000,
		// disabledHostCheck:true,
	    proxy: {
	      '/api': {
	        target: 'https://capitalone1.vip',
			changeOrigin:true,
	        pathRewrite: {
	          '^/api': ''
	        }
	      }
	    },
	}
}
