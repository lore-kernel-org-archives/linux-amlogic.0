Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC1E606A684
	for <linux-amlogic@archiver.kernel.org>; Thu,  3 Dec 2026 15:31:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uCxKnVGY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZrrGazld
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:In-Reply-To:
	Cc:To:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YCcoro5ErjUaqC/+f8ICp6RWwP6vzQzjXRl2u1HV6v4=; b=uCxKnVGYQeObQlsN6DEwFb+gxH
	dS80tLkscW77T9F9VLBCGzaImboOz+VRQQLfrEznES2zB4lGWqmWC0BLN8Iht7v1WMfYUuy58Sh3J
	1M470Vp5empvoLv5Z7l1U460bQB3g8EhWig75NHDybka6lQgtYJTUeOkuOm/9DAQj0sLq2ICQqiOl
	P4UFXTWD6op20pai4wfIPmEawwoZi9uIgn2LMiwGMMpkaj3qlBzmUAnvQ5ylDWynBevHglCbUnnXL
	S1EbhGVd267E4S+pXBgZa16GHxLM6QHHCnKY0pPyNKbvLSjhmYXsmc+uo++FH+CK7GfXYaBAR7gRL
	xem+kzwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8mS-0000000F8xp-156U;
	Thu, 03 Dec 2026 15:31:32 +0000
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8mF-0000000F8d8-0fQh
	for linux-amlogic@lists.infradead.org;
	Thu, 03 Dec 2026 15:31:21 +0000
Received: by mail-ej1-x632.google.com with SMTP id a640c23a62f3a-c4d427836e9so1896123866b.1
        for <linux-amlogic@lists.infradead.org>; Thu, 03 Dec 2026 07:31:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796311877; x=1796916677; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HmWhL+DeOeciO9Iy1R7ebDmA0LUnbpgYY0yYLokIUz4=;
        b=ZrrGazld9dBkp8UsYLc26RqefgaXda9n538OV7oYErl/GceTkPm2P2qrlsA0t37am2
         B7MOVo/1fTqZYTAB8E0qx/6wDtVhrUAd2kfShpwasGDnyiSwRdLW9061OHPXTAu4y4Jx
         btSEHX2wkRoEWsG7PlHWolvAf2bzSsvwTejmVAl/xOqHkkPi0k679BX4Eca9lm8D1xd+
         FG3bIAKinfdwi7CbJ77GrDWXhrLCA8GPanR/RFkEv0azSGzRu0UGAHok/p6VxaxbeLm/
         LQAOlG1CLVPzQxWeL4qcD2p+aOEAG+014cc2z8qv8GBc5bhn6o92LZwvdOtODq2oG359
         2cVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311877; x=1796916677;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HmWhL+DeOeciO9Iy1R7ebDmA0LUnbpgYY0yYLokIUz4=;
        b=Z22uPveNmoFmAhCGxTaOSjSqua1Gli6gNZkUJJZxu2RohCMreUrQ8Xc0VYbaz87YyU
         t4di2ePB23y2204vqo6REOZsky7YfNlUgQA+G2YxQlzJLBEsQM7fM4PCBtJKwePsCqTz
         oitUDFEAtmO7zwoNlnWMRj8IV6BoSl2Ycz3LGGO6VB132HtQYlVPoh99Edni2/KTpCod
         GfK4dZXquo1ZpZxSJUQDT6tOlq4HLfsoGpV/nIeiAZJ7/Sv05766DrpkNf9pRoOFu7ZG
         vJA2tAftY40EttSXY1qvXcy/D9uPFYph9aiPsMg4oHnTM49n1U5LYbkWZQOb5kdWI1wM
         z/CA==
X-Forwarded-Encrypted: i=1; AL+hErGFVI++CxwqJ6gCX5QJhV0jQQFMClHHdiLg7oDOhdQ1oMXeSRpxDYxky4LJ1NELnT7neYFSudG9StzDhWxG@lists.infradead.org
X-Gm-Message-State: APuU4Z/o5V8Gte4jqtXVcQT1Zc0VZ8SImmiH+q4axJUhmZuOw1T+HV2E
	mXYSThnEpeZ6YnkK+DEbVRFQIpnVPg1AEj8DveCmXL953NBIU0UCJh16a4puA8KlgCE=
X-Gm-Gg: AZFdTZcLg5c4h6I0cxFOKbKLCyQSHimmjcArU0YOt3uAyvfhqFGCiQltZFOoGswbwu4
	BwNDIWj3Z2PR8tNjUXBSoJZiAu2giWD8ryPi2HaGuToIWCoqblscQIcASb+0bAcDEImw+rnIBUs
	NgLt/5FSEQh+g1ht3fWxfkMnz3wzy6iCAkT4Su3TfVvF527TErduAYLNlopLMR75d4rezyOhjU6
	A3k418HZIJ6eCYhQd6P6FTTS4Bdc0fGpxSw0+DFTvfyaT41dKLMnBoKZgPpociJV+wQ4M22Tb+T
	Ll/oW0sG0Rhj49KBCnbBRtUzwxcmO5FRzmN3RsKwpmAJs/c1U1mmJgmcvxBR2+VL1i3M5sInBhe
	bIGbwVBHSzwfg9gocNuxZKWzHcnJ+jqdz63yz0idtLQ2zOQJe4YZ74utoPiXe2EevKdQuEEJSyW
	YMiACZTTKpLiQ0/XVSJG/uG2PNT55+yVYbooGtZUDmwv056MpKDv6NSkT5dIkNFiVSR32Wwj+l3
	TkmLoTPoeeUcMuqGAOmaH5EP88tYGXJtqfQd1aPl46czuWrDz/4Xvsd90zFi9+XmhjZmYchmM3c
	JhaHhAP2CVMhxAp13DLU+NKdf6GiuOxZ2RskxM0zsdggFjKVMc9Sz6qbgdZzLRf2zT0Z0Q==
X-Received: by 2002:a17:906:ee85:b0:c51:8d51:2907 with SMTP id a640c23a62f3a-c518d512fe8mr2671152966b.36.1796311877302;
        Thu, 03 Dec 2026 07:31:17 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2e6dsm82078640f8f.6.2026.12.03.07.31.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:31:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH RFC RFT v3 12/13] clk: meson: t7: Model the PLL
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
In-Reply-To: <20261201-meson_refactor_n-v3-12-f85a4460fd80@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-12-f85a4460fd80@amlogic.com>
Date: Thu, 03 Dec 2026 16:31:04 +0100
Message-Id: <179631186464.3767986.12375491563355304515.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=6225; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=pjYszQy58bkpou5JkxEBTYTSFa8OR2E3bzOB+5mEIxQ=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC3VZS6hyJXFaP7i+3jjV/+7nznPUFH6M81mLhDnduw
 a//NOs6SlkYxLgYZMUUWWq4q8XfSWp9mTVd5zbMHFYmkCEMXJwCMJH3Bgz/lALsNlr6H7j3b26G
 ouOBtTPWpx5+WqT5XGnL6ehu1yOHpzH803skM/0M9+zuNSamOqvCli9JuiJnl7Z/Xr3m0k++M26
 +ZgQA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_073119_243810_6D8A47BB 
X-CRM114-Status: GOOD (  22.89  )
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
> 
> Signed-off-by: Jian Hu <jian.hu@amlogic.com>
> ---
>  drivers/clk/meson/t7-pll.c | 192 +++++++++++++++++++++++++++++++++++----------
>  1 file changed, 150 insertions(+), 42 deletions(-)
>
> diff --git a/drivers/clk/meson/t7-pll.c b/drivers/clk/meson/t7-pll.c
> index 0a622f45fa36..fb20e9e5f991 100644
> --- a/drivers/clk/meson/t7-pll.c
> +++ b/drivers/clk/meson/t7-pll.c
> @@ -71,6 +71,34 @@
>  #define MCLK_PLL_CNTL4		0x10
>  #define MCLK_PLL_STS		0x14
>  
> +/* Force the pre-divider at 1 to minimize PLL jitter */
> +static const struct clk_div_table t7_pll_prediv_div_table[] = {
> +	{ .val = 1, .div = 1 },
> +	{ /* sentinel */ }
> +};
> +
> +static struct clk_regmap t7_gp0_prediv = {
> +	.data = &(struct clk_regmap_div_data){
> +		.offset = GP0PLL_CTRL0,
> +		.shift	= 10,
> +		.width	= 5,
> +		.table	= t7_pll_prediv_div_table,
> +		/*
> +		 * CLK_DIVIDER_INVALID_ZERO to report 0 Hz during registration.
> +		 * The same applies below.
> +		 */
> +		.flags = CLK_DIVIDER_INVALID_ZERO,
> +	},
> +	.hw.init = &(struct clk_init_data) {
> +		.name = "gp0_prediv",
> +		.ops = &clk_regmap_divider_ops,
> +		.parent_data = &(const struct clk_parent_data) {
> +			.fw_name = "in0",
> +		},
> +		.num_parents = 1,
> +	},
> +};
> +
>  static const struct pll_mult_range t7_media_pll_mult_range = {
>  	.min = 125,
>  	.max = 250,
> @@ -97,11 +125,6 @@ static struct clk_regmap t7_gp0_pll_dco = {
>  			.shift   = 0,
>  			.width   = 8,
>  		},
> -		.n = {
> -			.reg_off = GP0PLL_CTRL0,
> -			.shift   = 10,
> -			.width   = 5,
> -		},
>  		.l = {
>  			.reg_off = GP0PLL_STS,
>  			.shift   = 31,
> @@ -119,10 +142,11 @@ static struct clk_regmap t7_gp0_pll_dco = {
>  	.hw.init = &(struct clk_init_data){
>  		.name = "gp0_pll_dco",
>  		.ops = &meson_clk_pll_ops,
> -		.parent_data = &(const struct clk_parent_data) {
> -			.fw_name = "in0",
> +		.parent_hws = (const struct clk_hw *[]) {
> +			&t7_gp0_prediv.hw
>  		},
>  		.num_parents = 1,
> +		.flags = CLK_SET_RATE_PARENT,
>  	},
>  };
>  
> @@ -144,6 +168,24 @@ static struct clk_regmap t7_gp0_pll = {
>  	},
>  };
>  
> +static struct clk_regmap t7_gp1_prediv = {
> +	.data = &(struct clk_regmap_div_data){
> +		.offset = GP1PLL_CTRL0,
> +		.shift	= 16,
> +		.width	= 5,
> +		.table	= t7_pll_prediv_div_table,
> +		.flags	= CLK_DIVIDER_INVALID_ZERO,
> +	},
> +	.hw.init = &(struct clk_init_data) {
> +		.name = "gp1_prediv",
> +		.ops = &clk_regmap_divider_ops,
> +		.parent_data = &(const struct clk_parent_data) {
> +			.fw_name = "in0",
> +		},
> +		.num_parents = 1,
> +	},
> +};
> +
>  /*
>   * Compared with GP0 PLL, GP1 PLL is a newly designed PLL with
>   * a DCO range of 1.6GHz to 3.2GHz.
> @@ -171,11 +213,6 @@ static struct clk_regmap t7_gp1_pll_dco = {
>  			.shift   = 0,
>  			.width   = 8,
>  		},
> -		.n = {
> -			.reg_off = GP1PLL_CTRL0,
> -			.shift   = 16,
> -			.width   = 5,
> -		},
>  		.l = {
>  			.reg_off = GP1PLL_STS,
>  			.shift   = 31,
> @@ -193,10 +230,11 @@ static struct clk_regmap t7_gp1_pll_dco = {
>  	.hw.init = &(struct clk_init_data){
>  		.name = "gp1_pll_dco",
>  		.ops = &meson_clk_pll_ops,
> -		.parent_data = &(const struct clk_parent_data) {
> -			.fw_name = "in0",
> +		.parent_hws = (const struct clk_hw *[]) {
> +			&t7_gp1_prediv.hw
>  		},
>  		.num_parents = 1,
> +		.flags = CLK_SET_RATE_PARENT,
>  	},
>  };
>  
> @@ -218,6 +256,24 @@ static struct clk_regmap t7_gp1_pll = {
>  	},
>  };
>  
> +static struct clk_regmap t7_hifi_prediv = {
> +	.data = &(struct clk_regmap_div_data){
> +		.offset = HIFIPLL_CTRL0,
> +		.shift	= 10,
> +		.width	= 5,
> +		.table	= t7_pll_prediv_div_table,
> +		.flags	= CLK_DIVIDER_INVALID_ZERO,
> +	},
> +	.hw.init = &(struct clk_init_data) {
> +		.name = "hifi_prediv",
> +		.ops = &clk_regmap_divider_ops,
> +		.parent_data = &(const struct clk_parent_data) {
> +			.fw_name = "in0",
> +		},
> +		.num_parents = 1,
> +	},
> +};
> +
>  static const struct reg_sequence t7_hifi_init_regs[] = {
>  	{ .reg = HIFIPLL_CTRL1, .def = 0x00000000 },
>  	{ .reg = HIFIPLL_CTRL2, .def = 0x00000000 },
> @@ -239,11 +295,6 @@ static struct clk_regmap t7_hifi_pll_dco = {
>  			.shift   = 0,
>  			.width   = 8,
>  		},
> -		.n = {
> -			.reg_off = HIFIPLL_CTRL0,
> -			.shift   = 10,
> -			.width   = 5,
> -		},
>  		.frac = {
>  			.reg_off = HIFIPLL_CTRL1,
>  			.shift   = 0,
> @@ -267,10 +318,11 @@ static struct clk_regmap t7_hifi_pll_dco = {
>  	.hw.init = &(struct clk_init_data){
>  		.name = "hifi_pll_dco",
>  		.ops = &meson_clk_pll_ops,
> -		.parent_data = &(const struct clk_parent_data) {
> -			.fw_name = "in0",
> +		.parent_hws = (const struct clk_hw *[]) {
> +			&t7_hifi_prediv.hw
>  		},
>  		.num_parents = 1,
> +		.flags = CLK_SET_RATE_PARENT,
>  	},
>  };
>  
> @@ -292,6 +344,32 @@ static struct clk_regmap t7_hifi_pll = {
>  	},
>  };
>  
> +static struct clk_regmap t7_pcie_prediv = {
> +	.data = &(struct clk_regmap_div_data){
> +		.offset = PCIEPLL_CTRL0,
> +		.shift	= 10,
> +		.width	= 5,
> +		.table	= t7_pll_prediv_div_table,
> +		.flags	= CLK_DIVIDER_INVALID_ZERO,

So it means the valid value being, it divides by 2 at least ? 

> +	},
> +	.hw.init = &(struct clk_init_data) {
> +		.name = "pcie_prediv",
> +		.ops = &clk_regmap_divider_ops,
> +		.parent_data = &(const struct clk_parent_data) {
> +			.fw_name = "in0",
> +		},
> +		.num_parents = 1,
> +		/*
> +		 * The PCIe prediv register reads zero on power-on.
> +		 * CLK_DIVIDER_INVALID_ZERO makes the first rate return 0 Hz,
> +		 * which gets cached by CCF. The PCIe PLL enable callback
> +		 * later writes a valid non-zero divider value. Use
> +		 * CLK_GET_RATE_NOCACHE to avoid stale cached rate.
> +		 */
> +		.flags = CLK_GET_RATE_NOCACHE,

DCO registers first so the no cache is not necessary and would not have
been a correct solution anyway

-- 
Jerome


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
