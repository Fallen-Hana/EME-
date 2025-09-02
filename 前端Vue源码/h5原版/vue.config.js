module.exports = {
	devServer: {
		port:8080,
		//disabledHostCheck:true,
	    proxy: {
	      '/api': {
	        target: 'https://www.ycoin.test/api',
			changeOrigin:true,
	        pathRewrite: {
	          '^/api': ''
	        }
	      }
	    },
	}
}
