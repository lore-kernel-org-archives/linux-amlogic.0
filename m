Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E1E5606A31A
	for <linux-amlogic@archiver.kernel.org>; Fri, 11 Dec 2026 20:42:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zdQPwd/r;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iI/LYSl4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=C2LCKuls6/L9YgWHq0XzUdTvNVi5JQifMraHosLc4Y0=; b=zdQPwd/rkt8/nllhA5c5GeEOBn
	iJDYoXOydXlhWvJ5UjjoiDwP1I88sPT8XiS0qg1Y0l0WpbYMZDqV/tKyFGKaAoqZPkiib22DZxI2l
	0FjFCrFQU5qZ5mm2OLbhMFe9KoLfY8K8Wr8YKQ80viw9d9TvXUF4bYN7OglFVfPiTcmy4wUE1weqh
	D6g/lvCSUsFm8pOV0S2DqtxVtfaTlfbeEnmgU7hDHWRd97Yvti8Yw5idxTVPEEbxTnxa2GcFravuT
	7WSdeUEDs3KnyHP9Xz29ffMH0Z4mo7Sn6wdaJT43JCvi9753hs9j1AEHnQmiyJe0GiSL5FpFqkQy5
	lhzUiI/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc7S6-00000001wd3-3W37;
	Fri, 11 Dec 2026 20:42:50 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc7S5-00000001wbr-38Kb
	for linux-amlogic@lists.infradead.org;
	Fri, 11 Dec 2026 20:42:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3273C4133A;
	Fri, 11 Dec 2026 20:42:49 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797021769;
	b=vKJ8kPb8q4nVlefcfiElT2QzlEidVYWUo16oxrIGqGCb6i8hjvqQ7OatZgQIqXaXZ77E
	 fXFRaBT4/rz2vy4Bmld9kjC9BYtESqb4suMEru+M2rAggrw0htWd6SJGci+ofhM8X/lG3
	 E2exlaLCdFu7hXsMZ19tjo+IvnL7rvYK4pYP691BbFomAY+f1gqXtHwU3fHryyOi/mCkG
	 cD8cXtoqPsulDCY+4B2TDCJMgd5GIOzDHryUChDfLEyvmZTcjnjaRwM8T1Wl54vfru2lb
	 jIG6XS5sgTApFzm/oW/RTaPB5iOk3R+sZhbhqVmHBlRyWTSOlbMjqfDnUsLPRQGavqg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797021769;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XLiswDqN+NMrMFKdSlO9y6InycJ18GzOQJiiPIrKVGA=;
	b=2g61KlZRERwu+FOlT4F+BzRQdmFy43wqd6/nxd8zHLW0SzSVnKYaS8zS+LqmWcPsWDq3
	 qCaTR0vJAMu+SMXYzw0+5DFmjEKuVgo1aRmmd364s/px+BarH7EV1zbw9P3tuaeJSV5w9
	 /WghdNQ6Wk7odErjOCbFbJnpoUWmv+/QTHzQNetcX29q0kNY988C4l4Ucwvu7m9Ikx/H8
	 exFysR/F0KJ55dzoMSv7f8Gz+WohdihpjZq8hN3j/BlAO8tQGjod5HJqNkjf5zP7EV9Fk
	 g5xzuaFTmWRmpm4GO6FSgRCZTeq6GDdvmaqAEYH4VtyEHQNnRbSAjhHtLaLqjVIRXLA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 69C6F1F01567;
	Fri, 11 Dec 2026 20:42:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021769;
	bh=XLiswDqN+NMrMFKdSlO9y6InycJ18GzOQJiiPIrKVGA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iI/LYSl4te7aYRLsr9gOGPoBmxG/CxNKA6OGbxNExf+TeKX53k4OCnjsg6uYMyuWq
	 ZQyIilFyyx1SQXyaiSM0sgy2MTWN7NrmVAo3S3U9QwbQkcILM5v+/PmMEAYBkCjP5H
	 eV/oTeCkCnvALjvDQxIVaSVwIt16EdZ8Wd1nrNJHwJkp8tXnZ4QZyqqKNbYY2OANXV
	 Eii/AWLxb8HYfjffcrCESrecDhwVwFSWmInvkCAzaod5RCAXXXgLwLGklshBy3daYf
	 5ayXPOlgL0yUsA1QD0gZ+62KXiv4ZZ289jXuIa7za8JAyCREZ+vxuMcKObLh0l6znk
	 VCHvtlddafztA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E8FAF52A86;
	Fri, 11 Dec 2026 20:42:47 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Fri, 11 Dec 2026 21:41:47 +0100
Subject: [PATCH RFC/RFT 04/11] clk: meson: gxbb: enable rate setting for
 HDMI PLL
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261211-aml_pll_clock-v1-4-2c8087f6b0f1@aliel.fr>
References: <20261211-aml_pll_clock-v1-0-2c8087f6b0f1@aliel.fr>
In-Reply-To: <20261211-aml_pll_clock-v1-0-2c8087f6b0f1@aliel.fr>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jian Hu <jian.hu@amlogic.com>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3897;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=IrvPjPUbSFkor3uds/TszxMYFCHhHQtX/gfYVHTT2iA=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7ZMgo350ngmhpepjQuuWfL93L+7nrnp6KWPX6ZvanE5X
 usqJbq9o5SFQYyLQVZMkaV/ruWJd5ePnvm6Rz0FZg4rE8gQBi5OAZjIvEJGhjZ7rdgHhwV2mdUz
 rZywV2anbb9uY+vW5wbtJd6POjJU9Bn+195wisjXZnCdp5vGwL+7+rYIg7WYvYbs90u34s+9l7r
 CAAA=
X-Developer-Key: i=linux-kernel-dev@aliel.fr; a=openpgp;
 fpr=DFD863F61375BF917F0012173953305EF1D0EC3E
X-Endpoint-Received: by B4 Relay for linux-kernel-dev@aliel.fr/default with
 auth_id=744
X-Original-From: Ronald Claveau <linux-kernel-dev@aliel.fr>
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Reply-To: linux-kernel-dev@aliel.fr
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ronald Claveau <linux-kernel-dev@aliel.fr>

Currently, the GXBB HDMI PLL and its output dividers are registered
with read-only operations, leaving HDMI clock configuration to the
display driver via direct register writes.

Configure the multiplier range, initialization register sequence, and
`frac_mode` parameter for `gxbb_hdmi_pll_dco`, and switch it along with
the `hdmi_pll_od`, `hdmi_pll_od2`, and `hdmi_pll` dividers from read-only
to read-write clock ops.

Also drop `CLK_SET_RATE_PARENT` from the output dividers so they can
scale independently without always propagating rate changes up to the
DCO.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/gxbb.c | 37 +++++++++++++++++++++++++++++--------
 1 file changed, 29 insertions(+), 8 deletions(-)

diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
index 69ba06c367f2..e33d35505692 100644
--- a/drivers/clk/meson/gxbb.c
+++ b/drivers/clk/meson/gxbb.c
@@ -233,6 +233,18 @@ static struct clk_regmap gxbb_hdmi_prediv = {
 	},
 };
 
+static const struct pll_mult_range gxbb_hdmi_pll_mult_range = {
+	.min = 53,
+	.max = 123,
+};
+
+static const struct reg_sequence gxbb_hdmi_pll_init_regs[] = {
+	{ .reg = HHI_HDMI_PLL_CNTL3, .def = 0x0d5c5091 },
+	{ .reg = HHI_HDMI_PLL_CNTL4, .def = 0x801da72c },
+	{ .reg = HHI_HDMI_PLL_CNTL5, .def = 0x71486980 },
+	{ .reg = HHI_HDMI_PLL_CNTL6, .def = 0x00000e55 },
+};
+
 static struct clk_regmap gxbb_hdmi_pll_dco = {
 	.data = &(struct meson_clk_pll_data){
 		.en = {
@@ -250,6 +262,11 @@ static struct clk_regmap gxbb_hdmi_pll_dco = {
 			.shift   = 0,
 			.width   = 12,
 		},
+		.frac_mode = {
+			.reg_off = HHI_HDMI_PLL_CNTL2,
+			.shift   = 14,
+			.width   = 1,
+		},
 		.l = {
 			.reg_off = HHI_HDMI_PLL_CNTL,
 			.shift   = 31,
@@ -260,10 +277,14 @@ static struct clk_regmap gxbb_hdmi_pll_dco = {
 			.shift   = 28,
 			.width   = 1,
 		},
+		.range = &gxbb_hdmi_pll_mult_range,
+		.init_regs = gxbb_hdmi_pll_init_regs,
+		.init_count = ARRAY_SIZE(gxbb_hdmi_pll_init_regs),
+		.flags = CLK_MESON_PLL_ROUND_CLOSEST,
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll_dco",
-		.ops = &meson_clk_pll_ro_ops,
+		.ops = &meson_clk_pll_ops,
 		.parent_hws = (const struct clk_hw *[]) {
 			&gxbb_hdmi_prediv.hw
 		},
@@ -272,7 +293,7 @@ static struct clk_regmap gxbb_hdmi_pll_dco = {
 		 * Display directly handle hdmi pll registers ATM, we need
 		 * NOCACHE to keep our view of the clock as accurate as possible
 		 */
-		.flags = CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE | CLK_IGNORE_UNUSED,
 	},
 };
 
@@ -360,12 +381,12 @@ static struct clk_regmap gxbb_hdmi_pll_od = {
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll_od",
-		.ops = &clk_regmap_divider_ro_ops,
+		.ops = &clk_regmap_divider_ops,
 		.parent_hws = (const struct clk_hw *[]) {
 			&gxbb_hdmi_pll_dco.hw
 		},
 		.num_parents = 1,
-		.flags = CLK_GET_RATE_NOCACHE | CLK_SET_RATE_PARENT,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 
@@ -378,12 +399,12 @@ static struct clk_regmap gxbb_hdmi_pll_od2 = {
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll_od2",
-		.ops = &clk_regmap_divider_ro_ops,
+		.ops = &clk_regmap_divider_ops,
 		.parent_hws = (const struct clk_hw *[]) {
 			&gxbb_hdmi_pll_od.hw
 		},
 		.num_parents = 1,
-		.flags = CLK_GET_RATE_NOCACHE | CLK_SET_RATE_PARENT,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 
@@ -396,12 +417,12 @@ static struct clk_regmap gxbb_hdmi_pll = {
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "hdmi_pll",
-		.ops = &clk_regmap_divider_ro_ops,
+		.ops = &clk_regmap_divider_ops,
 		.parent_hws = (const struct clk_hw *[]) {
 			&gxbb_hdmi_pll_od2.hw
 		},
 		.num_parents = 1,
-		.flags = CLK_GET_RATE_NOCACHE | CLK_SET_RATE_PARENT,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 

-- 
2.56.1



_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
