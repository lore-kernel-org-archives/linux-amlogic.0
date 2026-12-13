Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4183606A680
	for <linux-amlogic@archiver.kernel.org>; Sun, 13 Dec 2026 10:05:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kvYyPFA+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NOM0ulqPbZWdrEtPtlcnDWq9h8A15KRgh2x0ST+PVVc=; b=kvYyPFA+QOOSP6qvXV22LEv6ud
	GO0OVX7g3ZsK6uiD2GebZDa0mXjgOHDCLIBXv/FvxQ9bJI4WhMMrTAAZxvlkfkWUzseAmovzqtqHA
	nud/dxVM+yWqtHMHi0yKwO9bpXnhCfjAxDiRzrqT60WzMjrYoqtNXlnD/mt+ccuOuZKHKckjYwzia
	ZjHrxO3rMr48reHs/JEEtvLcPxcSM1X16NqjkVPu6E/7Rkrt2NE43sRRm8ZMv+hdXwBjygfGZy5cN
	jhL8cq9kTayMmTh8D2tgLX5O/31BWCu8uXxkGDu/2E6Iee4T69QuJ9d8jL1QcVXEmFmzdxtd5yYvS
	3G3dwJBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgSD-00000004WKD-29rC;
	Sun, 13 Dec 2026 10:05:17 +0000
Received: from mail-wm1-f46.google.com ([209.85.128.46])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRZ-00000004VKp-0PES
	for linux-amlogic@lists.infradead.org;
	Sun, 13 Dec 2026 10:04:38 +0000
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so23297865e9.2
        for <linux-amlogic@lists.infradead.org>; Sun, 13 Dec 2026 02:04:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156275; x=1797761075;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4IvKpcfKmtvk6CEz3iECrAnTBq8g+e7/CCfE4s018CQ=;
        b=BGzfFwUATkdm0aIEL7GxXI3+hgVFpixaDfADilSKSGsWocDEru9McEOh9bLpjHIxu5
         k0Qr2O9lO4oDy5e9YC6ZzX5aXl+3rlZhY01x/yDRbzAUpnhQD6m5+GlGHar4UGVCK25m
         Zjd4TAFgjiawZJPoNbgW494Q5TIw8dhwMLosmrgU3b3bdtG10T5VzDFg6tLuwcFNZQYp
         7j09M2JU35gCV9K0R/zgwssnpUmoZEDCX44ChYcXVjen250Z1I7mkBUfNFyu9+g3qZKL
         ok3slLqdvYY4UEB3Ct2d8oFI8Z1p4Q56W5IORZNYlz/50yzXMiwunSfUB6Zxnauk7trf
         Z1uA==
X-Forwarded-Encrypted: i=1; AL+hErFEAGSDuZeb0S/1PXTbts9krKVtmMIIC4M3MNtGYJhoIsthy3TImF4wOG6w+msHEq4aip1MWqkk99lip57N@lists.infradead.org
X-Gm-Message-State: APuU4Z+ieye9uK7YIaU1geGxZ5bt88sOxmGQLtyk2yrhyeksZ/iIqeyL
	vIwZYUqLUqwzLQgcB4TEor07VjJqqickeCee+1WfOCrQ9yygUiPucE6I
X-Gm-Gg: AZFdTZfSncTVApBZPzwc6Wc3KgOZbl8I+6Fm9mVv+Xs6lyCs1o+e68aTMYqgaAopsFs
	WU974yfHcqYkqp7B1Nd5Wd2T8/6unfDf2KXrMht7+iYI09sj2yMJ0pI2fY1CV3UWXMlEdxupS3W
	mLpx4F+QWKPTOX5FIqLrEtCOIXgSV3iFZleOapOzfSHZ8olyrRnGPbrxO9AixJkC4gkpCIeonOX
	auZJJxCJItyDX74Xcymp+S5QIym4z7Q4LOxlMs0yniOYvVOT4WfA/jXzznIk1CU1PusZzmbuWt5
	unoPYEto39938ny0CtjEVnvyeoEzSJcE833VngLlqei9VlHf8bRqVOMNLeoh1AQ7xUa62MiXqwK
	19t77nat2aUlruhts71H/JIBrgWGh2iNYLcnzgJCQyicPyMh39CSMjz1LHfSvwRw8pg/r1AHA7M
	xqDb1W2WcpfBWbQbUMYEq3EfMANv+HclXcqXnxczE4qfCvUbVB1sj8oPdb5kd371CKCQMlBO4tn
	MP5qVTX+2QoI2QhLrodAg03bIBvpk5X/2CgZN59ZTTeRjfeTYmjwsGkubZ7RJwM5jbcNi0R1R50
	fVJM8h6p2kkuLDMPwkUcV3JOJrLY+KuGnFFaiwlTMaj81IdVvXgqgu9J+15ATFfpPGaypqSkOno
	GwjXdkzMAoh9AzY+1baKVMpcWpEST7fbj3y4dC5HY2F8DTQ==
X-Received: by 2002:a05:600c:350c:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bc368cb0f6mr56027425e9.34.1797156275197;
        Sun, 13 Dec 2026 02:04:35 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:34 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 09/22] clk: meson: t7: fix the HDMI PLL
Date: Sun, 13 Dec 2026 10:04:08 +0000
Message-ID: <20261213100421.907799-10-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_020437_227813_C0400822 
X-CRM114-Status: GOOD (  14.96  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The T7 HDMI PLL description is wrong, so the PLL does not lock, or runs
at a wrong rate:

- the multiplier field has 8 bits, not 9, so the rate search picks a
  pre-divider that does not lock;
- the fractional part of the multiplier is missing;
- the output divider is two 2-bit dividers. The third one divides only
  by 2 or 4, and the HDMI PHY clock comes before it;
- the PLL locks only with its reset held for 50 us after the enable.

The new init values (CTRL3/5 from the vendor U-Boot, CTRL4/6 from
meson-drm) lock on a VIM4 up to 165 MHz. A PLL left running by the
bootloader keeps its settings, so the boot picture stays.

Fixes: 140f074c3127 ("clk: meson: t7: add support for the T7 SoC PLL clock")
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/clk/meson/t7-pll.c | 52 +++++++++++++++++++++++++++++++-------
 1 file changed, 43 insertions(+), 9 deletions(-)

diff --git a/drivers/clk/meson/t7-pll.c b/drivers/clk/meson/t7-pll.c
index 0a622f45fa36..5d668282cc13 100644
--- a/drivers/clk/meson/t7-pll.c
+++ b/drivers/clk/meson/t7-pll.c
@@ -625,12 +625,13 @@ static struct clk_regmap t7_mpll3 = {
 };
 
 static const struct reg_sequence t7_hdmi_init_regs[] = {
+	{ .reg = HDMIPLL_CTRL0, .def = 0x0b100400 },
 	{ .reg = HDMIPLL_CTRL1, .def = 0x00000000 },
 	{ .reg = HDMIPLL_CTRL2, .def = 0x00000000 },
-	{ .reg = HDMIPLL_CTRL3, .def = 0x6a28dc00 },
-	{ .reg = HDMIPLL_CTRL4, .def = 0x65771290 },
-	{ .reg = HDMIPLL_CTRL5, .def = 0x39272000 },
-	{ .reg = HDMIPLL_CTRL6, .def = 0x56540000 }
+	{ .reg = HDMIPLL_CTRL3, .def = 0x6a685c00 },
+	{ .reg = HDMIPLL_CTRL4, .def = 0x33771290 },
+	{ .reg = HDMIPLL_CTRL5, .def = 0x3927200a },
+	{ .reg = HDMIPLL_CTRL6, .def = 0x55540000 }
 };
 
 static struct clk_regmap t7_hdmi_pll_dco = {
@@ -643,13 +644,18 @@ static struct clk_regmap t7_hdmi_pll_dco = {
 		.m = {
 			.reg_off = HDMIPLL_CTRL0,
 			.shift   = 0,
-			.width   = 9,
+			.width   = 8,
 		},
 		.n = {
 			.reg_off = HDMIPLL_CTRL0,
 			.shift   = 10,
 			.width   = 5,
 		},
+		.frac = {
+			.reg_off = HDMIPLL_CTRL1,
+			.shift   = 0,
+			.width   = 17,
+		},
 		.l = {
 			.reg_off = HDMIPLL_CTRL0,
 			.shift   = 31,
@@ -663,6 +669,8 @@ static struct clk_regmap t7_hdmi_pll_dco = {
 		.range = &t7_media_pll_mult_range,
 		.init_regs = t7_hdmi_init_regs,
 		.init_count = ARRAY_SIZE(t7_hdmi_init_regs),
+		.rst_delay_us = 50,
+		.flags = CLK_MESON_PLL_NOINIT_ENABLED,
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll_dco",
@@ -678,8 +686,8 @@ static struct clk_regmap t7_hdmi_pll_od = {
 	.data = &(struct clk_regmap_div_data){
 		.offset = HDMIPLL_CTRL0,
 		.shift = 16,
-		.width = 4,
-		.flags = CLK_DIVIDER_POWER_OF_TWO,
+		.width = 2,
+		.flags = CLK_DIVIDER_POWER_OF_TWO | CLK_DIVIDER_ROUND_CLOSEST,
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll_od",
@@ -692,18 +700,43 @@ static struct clk_regmap t7_hdmi_pll_od = {
 	},
 };
 
+static struct clk_regmap t7_hdmi_pll_od2 = {
+	.data = &(struct clk_regmap_div_data){
+		.offset = HDMIPLL_CTRL0,
+		.shift = 18,
+		.width = 2,
+		.flags = CLK_DIVIDER_POWER_OF_TWO | CLK_DIVIDER_ROUND_CLOSEST,
+	},
+	.hw.init = &(struct clk_init_data){
+		.name = "hdmi_pll_od2",
+		.ops = &clk_regmap_divider_ops,
+		.parent_hws = (const struct clk_hw *[]) {
+			&t7_hdmi_pll_od.hw
+		},
+		.num_parents = 1,
+		.flags = CLK_SET_RATE_PARENT,
+	},
+};
+
+static const struct clk_div_table t7_hdmi_pll_od3_table[] = {
+	{ .val = 1, .div = 2 },
+	{ .val = 2, .div = 4 },
+	{ }
+};
+
 static struct clk_regmap t7_hdmi_pll = {
 	.data = &(struct clk_regmap_div_data){
 		.offset = HDMIPLL_CTRL0,
 		.shift = 20,
 		.width = 2,
-		.flags = CLK_DIVIDER_POWER_OF_TWO,
+		.table = t7_hdmi_pll_od3_table,
+		.flags = CLK_DIVIDER_ROUND_CLOSEST,
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll",
 		.ops = &clk_regmap_divider_ops,
 		.parent_hws = (const struct clk_hw *[]) {
-			&t7_hdmi_pll_od.hw
+			&t7_hdmi_pll_od2.hw
 		},
 		.num_parents = 1,
 		.flags = CLK_SET_RATE_PARENT,
@@ -976,6 +1009,7 @@ static struct clk_hw *t7_hdmi_hw_clks[] = {
 	[CLKID_HDMI_PLL_DCO]		= &t7_hdmi_pll_dco.hw,
 	[CLKID_HDMI_PLL_OD]		= &t7_hdmi_pll_od.hw,
 	[CLKID_HDMI_PLL]		= &t7_hdmi_pll.hw,
+	[CLKID_HDMI_PLL_OD2]		= &t7_hdmi_pll_od2.hw,
 };
 
 static struct clk_hw *t7_mclk_hw_clks[] = {
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
