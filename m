Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A78E6606A6A7
	for <linux-amlogic@archiver.kernel.org>; Thu,  3 Dec 2026 15:31:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H0QCpCFo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FfCBlLDm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:In-Reply-To:
	Cc:To:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gsLXWE/QJc5m1KIZb34s7uPxxZzrZ/2fwlh9RgCTMD4=; b=H0QCpCFoMAic3C+7m2BDuDOtCE
	YJ6b8Y0CQvB0ZVJbwmpUyME76klV8x/BdGfpgOhpBiCSD6OFTAajlbOgxeWW+qPWLyYi71+SqGLyl
	BvWLti8bKE7ev3qzR845g8wF1o+uSuY5YeCOHm2l64vudqE64dxyonK6f/5Bq4nhsMOmsE+k3e8kW
	ZC+eHDysUK4kcA2ZGVWqxF1JAw/DSMU55EJ/eyZIUPqQYThmLcgcjVakzh5WKz9tid4rxdGM+LEkq
	4lL+WPvh76qT5rSTVNA+HWqBr12o7wUy5ywTbI9T2gUXbm/AyICSzCNZzLwYcK5NlA9ydEzX6P73y
	2HBn3eNw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8mI-0000000F8jS-0lhZ;
	Thu, 03 Dec 2026 15:31:22 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8mD-0000000F8by-2zF1
	for linux-amlogic@lists.infradead.org;
	Thu, 03 Dec 2026 15:31:19 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso102281675e9.2
        for <linux-amlogic@lists.infradead.org>; Thu, 03 Dec 2026 07:31:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796311876; x=1796916676; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=exn6w08qMoqoFd0e9jf/Bkd5N15S5LzYQrCBN3tku00=;
        b=FfCBlLDmvqe4gOfjGU0+gBviunOw+i9cRzrWuPwPsNPnHFt0R8FtuQTlr5dutqfH4u
         Hypey8h7xEVewzMyI5VqgurQXFLwAvD+yX/Pz/zihRU1Z7Lty/3wt2xteCDTfS2BJBAO
         3ktFm/QiJNLRpcaustKn62b/CL4tTii0I6I6HFWu9pt7Gv84UQo6SnpUUiWtjPfHNwsC
         uJHWGyF2cqaLABjZvKCZGXrppOBQnLZOqp5GCbhKyDWyZziMfrnC5znjtsobnBGp0IiO
         1XY402/6BntlVz9lvbYH3bEAjGz2G5+c/t13aqXI1IYu53PLqkD3bk59hau6PNMnfZvU
         6THg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311876; x=1796916676;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=exn6w08qMoqoFd0e9jf/Bkd5N15S5LzYQrCBN3tku00=;
        b=Ekm5+ABXfLPak2aKYsbsOEGz7TgVYupwqT7zklaIoT6dulzXtt3E9GNotZ+2ZGa+oY
         nQxs8xVr2v34De35woqmQQ2agUpZfzAyzWNpEGw0BG0Hw5o3GinFmVONRZsrsvNj5Kc0
         /CTqWKigkQKjtLPUKJpg/7AVnM5D1zFLazIb2MnRa9ZbcHsI04QKK4jZuylDfl09juvt
         RYx+khrbpVmqnpeRjbktSGS4K+mlIaCaWLJcpb83ZmnYxGpEeaHfbmK4OQcp2pyRE+X7
         FLnZ6LJmf7p+eUnbf/+E7lGNJ7VjqZozcHSX2y7qyEt98R/1c40XoAwr2pieYZSOieyW
         zlSw==
X-Forwarded-Encrypted: i=1; AL+hErHePPxG7uF23cfLhqp3JDuQ3FQ/IKTYZEkLLu3azQO//blApWf9EqrS/7HNbmhT5N2fJki0pQlqSQr+WAo5@lists.infradead.org
X-Gm-Message-State: APuU4Z/O2UEBx8cbvqrpKCXkkhyM4tyfNCm67NRxgK7U6nKylfDGRF+Y
	vDBn3FFVzj++rq6xBuVPyc2I+M6D2kwtVApHWGhykhtFOFkwdJs9mcO8/jOuJvjHmbs=
X-Gm-Gg: AZFdTZewwf8RYdp6R8MnCZIDrFSbJ9NpKuBz293YIU+1TFAmpNfwDC0cjLoPr9AgpsM
	a1WvjZeQUQY3cSOeKzjRLeXUip32KeBTzuApd/Fper9CQ9qKYHYr455NFSfqMePzc0EAqwxsitt
	DRt8HSehpnvU8my/lKXRvs49UqnXz4NnK/6YLgfnBTPKtV2DZYXBqiCp16O8UoYmzhirnGWWj2K
	GLTCI7jTUiMDxUFU4HX/dMelI0/13KbZoy3wXA2mIRWn9JUhiPTzahtTlXewXhgll100+NBRrS0
	K44BfEYepdQRwRuK6N/pTWfJDREX4cisZrwSUQYryAs+icHAqvujR1WK9vwCHfWM1wQ12nfHceJ
	GYqNqOomiGHP+IITj995IYKBvuGprCtc0VIvaRd8n9irj2NKl+o/oyGcYid+uL4ZUr+KH3LSgfr
	Hv+ZA1O0KLvEpoqETVjPq4qPTvCcFcrK+CioxVTiMx1dfbsHPxJ0Pr7uS4h38GtJ7Hm5DXxikdN
	v1xOty1hoEus+w7iFQiZ3Lt4kQoqp+lqUJDBv5wWVyM5y+vTTGgC5UULTcqBEZhnBALSu+gKDuB
	W+iQ2EVmJW5m3oyEuQtXmX4tVi3VIBe8emJ/pTKlz4/l/2cN
X-Received: by 2002:a05:600c:19d0:b0:4bb:c483:ecaf with SMTP id 5b1f17b1804b1-4bbc483edc0mr251708035e9.4.1796311875800;
        Thu, 03 Dec 2026 07:31:15 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe007079fsm89417325e9.15.2026.12.03.07.31.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:31:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH RFC RFT v3 09/13] clk: meson: meson8: Model the PLL
 pre-divider as a divider clock
From: Jerome Brunet <jbrunet@baylibre.com>
To: Jian Hu <jian.hu@amlogic.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Carlo Caione <ccaione@baylibre.com>, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org
In-Reply-To: <20261201-meson_refactor_n-v3-9-f85a4460fd80@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-9-f85a4460fd80@amlogic.com>
Date: Thu, 03 Dec 2026 16:31:04 +0100
Message-Id: <179631186464.3767986.520557412389051118.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=8451; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=b6A6TTqc5NZS5/jPLzXt7sXWPOmvVbJej5zOFC6V3pg=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC3VZ9lyZXX7fWijq3a9HP0oXXy75KWxTyTfFsWZDf8
 erDRb9ZHaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZjIqv8Mf/jN+lyvcLEs95zk
 39GlVr/C+uVEk33V+TwPd/UfUdJi28vwV64uv63TXkXY88sB3v25YZ8q76V5HfNZs/CO2bHExKc
 dbAA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_073118_234083_1B50A790 
X-CRM114-Status: GOOD (  23.29  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> The pre-divider is currently described by a dedicated n parameter,
> although it is a plain divider between the input clock and the DCO.
> 
> Model it as a regular divider clock and make it the parent of the DCO.

Martin, you've been the most active meson8 user. Any chance you could try this and
let us know what you think ?

> 
> Signed-off-by: Jian Hu <jian.hu@amlogic.com>
> ---
>  drivers/clk/meson/meson8-ddr.c |  33 +++++++--
>  drivers/clk/meson/meson8b.c    | 153 +++++++++++++++++++++++++++++++----------
>  2 files changed, 144 insertions(+), 42 deletions(-)
>
> diff --git a/drivers/clk/meson/meson8-ddr.c b/drivers/clk/meson/meson8-ddr.c
> index 0f93774f7371..4bf40fb86dbe 100644
> --- a/drivers/clk/meson/meson8-ddr.c
> +++ b/drivers/clk/meson/meson8-ddr.c
> @@ -23,6 +23,29 @@
>  #define DDR_CLK_CNTL			0x18
>  #define DDR_CLK_STS			0x1c
>  
> +static struct clk_regmap meson8_ddr_prediv = {
> +	.data = &(struct clk_regmap_div_data){
> +		.offset = AM_DDR_PLL_CNTL,
> +		.shift	= 9,
> +		.width	= 5,
> +		/*
> +		 * CLK_DIVIDER_ONE_BASED: the register value is the divisor
> +		 * itself, so a value of 1 gives a divisor of 1 and the PLL
> +		 * input is not divided. The hardware keeps this pre-divider
> +		 * at 1, which minimizes the PLL jitter.
> +		 */
> +		.flags	= CLK_DIVIDER_ONE_BASED,
> +	},
> +	.hw.init = &(struct clk_init_data){
> +		.name = "ddr_prediv",
> +		.ops = &clk_regmap_divider_ro_ops,
> +		.parent_data = &(const struct clk_parent_data) {
> +			.fw_name = "xtal",
> +		},
> +		.num_parents = 1,
> +	},
> +};
> +
>  static struct clk_regmap meson8_ddr_pll_dco = {
>  	.data = &(struct meson_clk_pll_data){
>  		.en = {
> @@ -35,11 +58,6 @@ static struct clk_regmap meson8_ddr_pll_dco = {
>  			.shift   = 0,
>  			.width   = 9,
>  		},
> -		.n = {
> -			.reg_off = AM_DDR_PLL_CNTL,
> -			.shift   = 9,
> -			.width   = 5,
> -		},
>  		.l = {
>  			.reg_off = AM_DDR_PLL_CNTL,
>  			.shift   = 31,
> @@ -54,8 +72,8 @@ static struct clk_regmap meson8_ddr_pll_dco = {
>  	.hw.init = &(struct clk_init_data){
>  		.name = "ddr_pll_dco",
>  		.ops = &meson_clk_pll_ro_ops,
> -		.parent_data = &(const struct clk_parent_data) {
> -			.fw_name = "xtal",
> +		.parent_hws = (const struct clk_hw *[]) {
> +			&meson8_ddr_prediv.hw
>  		},
>  		.num_parents = 1,
>  	},
> @@ -79,6 +97,7 @@ static struct clk_regmap meson8_ddr_pll = {
>  };
>  
>  static struct clk_hw *meson8_ddr_hw_clks[] = {
> +	[DDR_CLKID_DDR_PREDIV]		= &meson8_ddr_prediv.hw,
>  	[DDR_CLKID_DDR_PLL_DCO]		= &meson8_ddr_pll_dco.hw,
>  	[DDR_CLKID_DDR_PLL]		= &meson8_ddr_pll.hw,
>  };
> diff --git a/drivers/clk/meson/meson8b.c b/drivers/clk/meson/meson8b.c
> index bc029c6ab622..ae2bab501597 100644
> --- a/drivers/clk/meson/meson8b.c
> +++ b/drivers/clk/meson/meson8b.c
> @@ -119,6 +119,31 @@ static const struct pll_params_table sys_pll_params_table[] = {
>  	{ /* sentinel */ },
>  };
>  
> +static struct clk_regmap meson8b_fixed_prediv = {
> +	.data = &(struct clk_regmap_div_data){
> +		.offset = HHI_MPLL_CNTL,
> +		.shift	= 9,
> +		.width	= 5,
> +		/*
> +		 * CLK_DIVIDER_ONE_BASED: the register value is the divisor
> +		 * itself, so a value of 4 gives a divisor of 4.
> +		 * The hardware design sets the division factor of this prescaler
> +		 * to 4 to produce a 2.55G output.
> +		 */
> +		.flags	= CLK_DIVIDER_ONE_BASED,
> +	},
> +	.hw.init = &(struct clk_init_data){
> +		.name = "fixed_prediv",
> +		.ops = &clk_regmap_divider_ro_ops,
> +		.parent_data = &(const struct clk_parent_data) {
> +			.fw_name = "xtal",
> +			.name = "xtal",
> +			.index = -1,
> +		},
> +		.num_parents = 1,
> +	},
> +};
> +
>  static struct clk_regmap meson8b_fixed_pll_dco = {
>  	.data = &(struct meson_clk_pll_data){
>  		.en = {
> @@ -131,11 +156,6 @@ static struct clk_regmap meson8b_fixed_pll_dco = {
>  			.shift   = 0,
>  			.width   = 9,
>  		},
> -		.n = {
> -			.reg_off = HHI_MPLL_CNTL,
> -			.shift   = 9,
> -			.width   = 5,
> -		},
>  		.frac = {
>  			.reg_off = HHI_MPLL_CNTL2,
>  			.shift   = 0,
> @@ -155,10 +175,8 @@ static struct clk_regmap meson8b_fixed_pll_dco = {
>  	.hw.init = &(struct clk_init_data){
>  		.name = "fixed_pll_dco",
>  		.ops = &meson_clk_pll_ro_ops,
> -		.parent_data = &(const struct clk_parent_data) {
> -			.fw_name = "xtal",
> -			.name = "xtal",
> -			.index = -1,
> +		.parent_hws = (const struct clk_hw *[]) {
> +			&meson8b_fixed_prediv.hw
>  		},
>  		.num_parents = 1,
>  	},
> @@ -185,17 +203,42 @@ static struct clk_regmap meson8b_fixed_pll = {
>  	},
>  };
>  
> +/* Force the pre-divider at 1 to minimize PLL jitter */
> +static const struct clk_div_table meson8b_pll_prediv_div_table[] = {
> +	{ .val = 1, .div = 1 },
> +	{ /* sentinel */ }
> +};
> +
> +static struct clk_regmap meson8b_hdmi_prediv = {
> +	.data = &(struct clk_regmap_div_data){
> +		.offset = HHI_VID_PLL_CNTL,
> +		.shift	= 10,
> +		.width	= 5,
> +		.table	= meson8b_pll_prediv_div_table,
> +		.flags	= CLK_DIVIDER_INVALID_ZERO,
> +	},
> +	.hw.init = &(struct clk_init_data){
> +		.name = "hdmi_prediv",
> +		.ops = &clk_regmap_divider_ops,
> +		.parent_data = &(const struct clk_parent_data) {
> +			.fw_name = "xtal",
> +			.index = -1,
> +		},
> +		.num_parents = 1,
> +	},
> +};
> +
>  static struct clk_fixed_factor hdmi_pll_dco_in = {
>  	.mult = 2,
>  	.div = 1,
>  	.hw.init = &(struct clk_init_data){
>  		.name = "hdmi_pll_dco_in",
>  		.ops = &clk_fixed_factor_ops,
> -		.parent_data = &(const struct clk_parent_data) {
> -			.fw_name = "xtal",
> -			.index = -1,
> +		.parent_hws = (const struct clk_hw *[]) {
> +			&meson8b_hdmi_prediv.hw
>  		},
>  		.num_parents = 1,
> +		.flags = CLK_SET_RATE_PARENT,
>  	},
>  };
>  
> @@ -247,11 +290,6 @@ static struct clk_regmap meson8b_hdmi_pll_dco = {
>  			.shift   = 0,
>  			.width   = 9,
>  		},
> -		.n = {
> -			.reg_off = HHI_VID_PLL_CNTL,
> -			.shift   = 10,
> -			.width   = 5,
> -		},
>  		.frac = {
>  			.reg_off = HHI_VID_PLL_CNTL2,
>  			.shift   = 0,
> @@ -279,6 +317,7 @@ static struct clk_regmap meson8b_hdmi_pll_dco = {
>  			&hdmi_pll_dco_in.hw
>  		},
>  		.num_parents = 1,
> +		.flags = CLK_SET_RATE_PARENT,
>  	},
>  };
>  
> @@ -318,6 +357,26 @@ static struct clk_regmap meson8b_hdmi_pll_hdmi_out = {
>  	},
>  };
>  
> +static struct clk_regmap meson8b_sys_prediv = {
> +	.data = &(struct clk_regmap_div_data){
> +		.offset = HHI_SYS_PLL_CNTL,
> +		.shift	= 9,
> +		.width	= 5,
> +		.table	= meson8b_pll_prediv_div_table,
> +		.flags	= CLK_DIVIDER_INVALID_ZERO,
> +	},
> +	.hw.init = &(struct clk_init_data){
> +		.name = "sys_prediv",
> +		.ops = &clk_regmap_divider_ops,
> +		.parent_data = &(const struct clk_parent_data) {
> +			.fw_name = "xtal",
> +			.name = "xtal",
> +			.index = -1,
> +		},
> +		.num_parents = 1,
> +	},
> +};
> +
>  static struct clk_regmap meson8b_sys_pll_dco = {
>  	.data = &(struct meson_clk_pll_data){
>  		.en = {
> @@ -330,11 +389,6 @@ static struct clk_regmap meson8b_sys_pll_dco = {
>  			.shift   = 0,
>  			.width   = 9,
>  		},
> -		.n = {
> -			.reg_off = HHI_SYS_PLL_CNTL,
> -			.shift   = 9,
> -			.width   = 5,
> -		},
>  		.l = {
>  			.reg_off = HHI_SYS_PLL_CNTL,
>  			.shift   = 31,
> @@ -350,12 +404,11 @@ static struct clk_regmap meson8b_sys_pll_dco = {
>  	.hw.init = &(struct clk_init_data){
>  		.name = "sys_pll_dco",
>  		.ops = &meson_clk_pll_ops,
> -		.parent_data = &(const struct clk_parent_data) {
> -			.fw_name = "xtal",
> -			.name = "xtal",
> -			.index = -1,
> +		.parent_hws = (const struct clk_hw *[]) {
> +			&meson8b_sys_prediv.hw
>  		},
>  		.num_parents = 1,
> +		.flags = CLK_SET_RATE_PARENT,
>  	},
>  };
>  
> @@ -2035,6 +2088,32 @@ static struct clk_regmap meson8b_mali = {
>  	},
>  };
>  
> +/* The GP PLL needs pre-divider 3 to achieve the target frequency 364Mhz */
> +static const struct clk_div_table meson8b_gp_prediv_div_table[] = {
> +	{ .val = 3, .div = 3 },
> +	{ /* sentinel */ }
> +};
> +
> +static struct clk_regmap meson8m2_gp_prediv = {
> +	.data = &(struct clk_regmap_div_data){
> +		.offset = HHI_GP_PLL_CNTL,
> +		.shift	= 9,
> +		.width	= 5,
> +		.table	= meson8b_gp_prediv_div_table,

You are going to divide by 3 an extra time with table unmodified

-- 
Jerome


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
