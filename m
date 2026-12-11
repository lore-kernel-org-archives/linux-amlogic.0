Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E70BE606A327
	for <linux-amlogic@archiver.kernel.org>; Fri, 11 Dec 2026 20:42:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AT+4NaP4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BrZS3PW+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4fhOwWadqQfskmTORYi4Dr3RuugOEYnZm41EO0yKNsY=; b=AT+4NaP4gPyOPq8q+NK7KqSJ6S
	0L1pITT0k+chBV3X3/3jYnGPPmUdD2z9C69tyFbJfGVRZC2YAGrGJAb+iNw+VwpzSDOuELxfXFdbI
	4nrhyK1WpgfQIAA5TmIkttMAN2BXzZsbA/9cwUnmaStLp+irZyZlRJh8nMoZufQ7DKiTMp5ftPaVG
	86BCySpDLpwcGDckMl3D8+kPT5ZCWAqWa/B+R9FOqZ26s4QcnUEKu70tddOhmQLQjd0bmrdu+fKIO
	JjybQUhBZFMG/ZLOTr48lTP7hoZ/iKy6dCqyoK3vK7eOMMfSXsKiuOjcJUtVKC61zHVZfATRl4j5R
	vrICmz3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc7SB-00000001whG-0p0l;
	Fri, 11 Dec 2026 20:42:55 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc7S6-00000001wcJ-0z6O
	for linux-amlogic@lists.infradead.org;
	Fri, 11 Dec 2026 20:42:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 02D2742BD0;
	Fri, 11 Dec 2026 20:42:50 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797021769;
	b=kOsOXn26wVQFN5QeCzqpjyimIDBSkx0NcazcYFsm0i1zl6OW/FDgkPIgNZ9qjy27oyEf
	 1SvGiu+UaItc7PJXnZm7B3kI+ctI9AYjyg8rbH381fZfuUcBhQ4z3jIDkbkQlx8T5IzHM
	 pXb9ivJlg/GFWhyDwmDnXd/8pxDJo5RX9ccCbjTBaJA0+gFpV+xAuOcUIK//h1oemFBFo
	 9NKDU8IjWjpCAJsZspbe7dwmNMo9AydFLBG2ylItlClirQ2xIvrcTTZHTSWTDIwLUuXwB
	 c3adELvDUn20NRZO8xN+CqpeG78H3A0fPAeGm0ZMB0RK6Hd9bJbSaG/J2rMf88bpcSg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797021769;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cCr++6Gj2YBmL3rujsYjZAmEoME2hcUQP21k4Eb1kJU=;
	b=C7E5Jzwhum0eiEI+00ToSIZSeen/dUtcmN0817II6MrTd6QHGusWJnzh8tji5zkgBgSr
	 YYxhSwgeexiAaSgkQrFUmqWv5pvdVHw9/6QVrxzUq7Rt4OGJI7MQqFq/zZCwHRlHeUzoz
	 y9bjZKFvFUUmptSFyzOqG8z8JdB1ABJeDEppbln+TV7BR5zhuqKupcfloP3FvQMSo+Ho7
	 VY31PbwiRf0R0bbI5xceZ403lFObejG7HtlSb7d+oa8oRZIdXsbF0Ekn4IK8lFTOQwekL
	 nDLK6dSEhuln3VRq69J/AeAPnUh1V8HXEUCnlOzB8lPj3r/9mfgoexNMKobFfdYayXw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3A0AA1F01569;
	Fri, 11 Dec 2026 20:42:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021769;
	bh=cCr++6Gj2YBmL3rujsYjZAmEoME2hcUQP21k4Eb1kJU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BrZS3PW+xlXUPBAEP7jTf7iY7vX1KQBLqUHRK7w0jmpA1AHEvbP40yUAoHu363E1N
	 HiOL4xVUe4oPr2jpPQ+0qcC3OBfgQMb3F40c9SqZYSTDDalbi1xi33p/3emBYYx7v/
	 nsTPXr5hd7gpwgqlSB55NlJP541Z3Yu873i9ioqt50RPgHdUyEdqdnYnpI43HS/X0l
	 /zfzUCicnhKLCI1fqgxNcZze6LpJe4mw45zshTKMS77oI9cMott7gpdXh36sddTXdu
	 jnUhX0KvfEbfKlw4dwhhhLQFUwqqd+tI60D/YVzr9eMCF1pfZ18X8H/iGTXGuwA8EI
	 syBAfCvoM1R2Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BE05A52A94;
	Fri, 11 Dec 2026 20:42:48 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Fri, 11 Dec 2026 21:41:51 +0100
Subject: [PATCH RFC/RFT 08/11] clk: meson: gxbb: only expose vid_pll input
 4 for vclk2_sel
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261211-aml_pll_clock-v1-8-2c8087f6b0f1@aliel.fr>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2207;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=UJ3rWMvtYSMzO66jQZ3Ypi7w5BS25GngbISe0QZR6vc=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7ZMguMntg/3LQ5+7QxJ/n4yh9nK4ewbDpX8VU+2Hvwzs
 y306yHjjlIWBjEuBlkxRZb+uZYn3l0+eubrHvUUmDmsTCBDGLg4BWAiuy4xMvybZRBvLfXq6Sdp
 kZ9smk//sXLqh2dHN92X6E2yf9vQyMvIcNSTf8usJQfm3rDtPRP5h22v0qKnXrNOPhWoPbenLOj
 0HV4A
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

On GXBB/GXL/GXM, the vclk_sel and vclk2_sel muxes expose vid_pll on two
inputs: index 0 and index 4. The parent array currently lists
gxbb_vid_pll.hw at both positions. Since clk_set_parent() resolves the
requested parent by looking up its clk_hw in that array, it always
matches index 0 and the input at index 4 can never be selected through
the clock framework.

As a consequence, the meson DRM driver has to bypass the CCF and write
the mux field of HHI_VIID_CLK_CNTL directly to select index 4 for
vclk2 on these SoCs, while G12A uses index 0 and could already go
through clk_set_parent().

Describe input 4 as the only vid_pll parent of vclk2_sel so
clk_set_parent(vid_pll) reproduces it.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/gxbb.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
index d30c38a31f85..bcaa2c24086c 100644
--- a/drivers/clk/meson/gxbb.c
+++ b/drivers/clk/meson/gxbb.c
@@ -2074,11 +2074,24 @@ static struct clk_regmap gxbb_vclk_sel = {
 	},
 };
 
+static const struct clk_hw *gxbb_vclk2_parents[] = {
+	&gxbb_fclk_div4.hw,	/* hw value 1 */
+	&gxbb_fclk_div3.hw,	/* 2 */
+	&gxbb_fclk_div5.hw,	/* 3 */
+	&gxbb_vid_pll.hw,	/* 4 */
+	&gxbb_fclk_div7.hw,	/* 5 */
+	&gxbb_mpll1.hw,		/* 6 */
+};
+
+/* Input 0 is a duplicate of vid_pll (input 4), leave it out */
+static u32 gxbb_vclk2_parents_val_table[] = { 1, 2, 3, 4, 5, 6 };
+
 static struct clk_regmap gxbb_vclk2_sel = {
 	.data = &(struct clk_regmap_mux_data){
 		.offset = HHI_VIID_CLK_CNTL,
 		.mask = 0x7,
 		.shift = 16,
+		.table = gxbb_vclk2_parents_val_table,
 	},
 	.hw.init = &(struct clk_init_data){
 		.name = "vclk2_sel",
@@ -2088,8 +2101,8 @@ static struct clk_regmap gxbb_vclk2_sel = {
 		 * vid_pll, fclk_div4, fclk_div3, fclk_div5,
 		 * vid_pll, fclk_div7, mp1
 		 */
-		.parent_hws = gxbb_vclk_parents,
-		.num_parents = ARRAY_SIZE(gxbb_vclk_parents),
+		.parent_hws = gxbb_vclk2_parents,
+		.num_parents = ARRAY_SIZE(gxbb_vclk2_parents),
 		.flags = CLK_SET_RATE_NO_REPARENT | CLK_GET_RATE_NOCACHE,
 	},
 };

-- 
2.56.1



_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
