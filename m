Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D36C7606A31A
	for <linux-amlogic@archiver.kernel.org>; Fri, 11 Dec 2026 20:42:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2dc/X6B4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IlgBc7lz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=l348RpQn7TY2qe6UEZc9uX3rV/w2ZK2kVwKfccfGIaE=; b=2dc/X6B4RILElwyu1NwA6x2GwA
	EGMxlrjjlQruRjjiAi4m5A1pO0bMZcIJeE99swHQgErmGd2j9JRoWZ1VzweCsjCDJrz8etW6KcMH+
	93XW7rnGVCXFRvUlMSe3wuhHPFsD0A6FDuqne0MhkVWi91THz8iwcxJ+6Ev1F4rX1TnLsjT4hvl9c
	1FjFg44gIMZt00aY6njenWiMtDYbdh7je9fDMCaKMMZZe8hviNBloXb8nxKrKfm7IAsDr3cuE9eOY
	NG+fVl1XLZEErnTq7KYGdwouazdMM7RcAieuX0HQtQ8vpn+ots6OHQHkeU8AlQ21797IgviH0YPXK
	TrYjfUbQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc7SB-00000001wgx-0643;
	Fri, 11 Dec 2026 20:42:55 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc7S5-00000001wbz-3hxz
	for linux-amlogic@lists.infradead.org;
	Fri, 11 Dec 2026 20:42:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A295241698;
	Fri, 11 Dec 2026 20:42:49 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797021769;
	b=KmEQzJ9MuwartACTm93uydnqo5eEsKLI9tHb3LmKdikOL32/M41uBKTr4lwUHwYdBwQN
	 djUWtYQ9XKNx45MDCOytfDor0HArppbWB+a+1Gj92009A9+2bRtA5Ot3uq2eDbwOHXrnT
	 tHNBj4LBRLB3dLA6YcwQvvgy8BbcMnIuXJObI8As7fBA0HwRMGwVGUdcHTtxnUqkpB547
	 rVSSSoTwus6NewhYmldXRIe8tlnoQYcyHT7Hh0E3c5LlGnqhmnbpP8W0IE7wOhfH6Atyx
	 GYo+TBO27TRLeC06RH1ShrGitCui2NR0u7ofWgUq+0BLSHc2a/wuXzy8DNTMjOscl3A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797021769;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=AV07+q2wAJ+hqS8N0nWF4xTYltYpYdPz8Im20a7zl0U=;
	b=dM4n8Tzw+Rv9IRqgFt6utd6iuB6UWKdH9KUwuts/xRFnOntYhwnfxPM7Ismw/s4irHua
	 ErwTh3RVDqf1WMP4amY4PCU23vGHmRamO0rWClJmwJzfnELCSQJZM02R9geWLLb4OJ+BF
	 XLunfg6DEjygBsOiE2bCDisD0P4IYKQ7K4006myU1Et0x3QSHglAZ9Sm+nEiYXc8srs3S
	 rzhgK4m97qdOuEuxx3qaSqu7T0p1/R2+iElclDZ5VvaEbGfbifuE18ibIDtCahq04HHL7
	 kYr2zvP/Y9NZ7fIQdczMt6CiKlmxzekF17J1zzNDY4YZHBOeomSlJoJ2L5+dIHEnZtg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D52C11F01563;
	Fri, 11 Dec 2026 20:42:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021769;
	bh=AV07+q2wAJ+hqS8N0nWF4xTYltYpYdPz8Im20a7zl0U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IlgBc7lzJGzYjvXWBE0KlKu9zsiHownho62XidYqjqw/T9AVKluPsd65Eo/D1djpG
	 DJNGUSCyjkO4KrvW5inq8/0e4CziGDT1pWKoq0daT7/tJ6LYQgUnndIZNQPxXWN+44
	 ARCBpJ21Gcgt6b80Fu/8Tr8EeGpuVy/STzJNMM9HXKe8wd0hNJ1szUw35v7l6atSQR
	 eHFgWAzkG9dmxB5SKXP2/52uJxbnYrgNvlTkFrqQ19o/82iRrWPpPrr9+c8ItrP+wI
	 LmeB7Gr6qOruQYe95fJqnDqyIh+dZhN2e9hX0rJf78tAFZlVaBPb4KAMbZysBQFT6q
	 /Rz1//xVHIlbA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 660A452A8E;
	Fri, 11 Dec 2026 20:42:48 +0000 (UTC)
From: Ronald Claveau via B4 Relay <devnull+linux-kernel-dev.aliel.fr@kernel.org>
Date: Fri, 11 Dec 2026 21:41:49 +0100
Subject: [PATCH RFC/RFT 06/11] clk: meson: gxbb: enable rate setting for
 vid_pll_div
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261211-aml_pll_clock-v1-6-2c8087f6b0f1@aliel.fr>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1458;
 i=linux-kernel-dev@aliel.fr; h=from:subject:message-id;
 bh=9ytZLgxYFxPsSUImShE2Jjj9A+Nhu3wcIWUth52N+uA=;
 b=owGbwMvMwCWm1SvKXP3cUInxtFoSQ7ZMgl3SjeV8uTMbl+tMObTgYjHjv/+CX3UdBBRPGwqdn
 rVg672HHaUsDGJcDLJiiiz9cy1PvLt89MzXPeopMHNYmUCGMHBxCsBE1ixnZPh+auMVrgVW+wPZ
 Pyy+kDnb2cgxkmsNs3mwMWf9xen6fSqMDIei/36/9Lg6NLkxMHe7rgEDf2S704LX/5S/N7+ccco
 wmB0A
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

Now that `meson_vid_pll_div_ops` supports rate configuration, switch
`gxbb_vid_pll_div` from read-only to read-write clock operations.

Add the `preset` bitfield definition in `HHI_VID_PLL_CLK_DIV` and drop
`CLK_SET_RATE_PARENT` so the video PLL divider can adjust its ratio
independently of its parent clock.

Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
---
 drivers/clk/meson/gxbb.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/meson/gxbb.c b/drivers/clk/meson/gxbb.c
index c2175da6c8d8..d30c38a31f85 100644
--- a/drivers/clk/meson/gxbb.c
+++ b/drivers/clk/meson/gxbb.c
@@ -1967,6 +1967,11 @@ static struct clk_regmap gxbb_vid_pll_div = {
 			.shift   = 0,
 			.width   = 15,
 		},
+		.preset = {
+			.reg_off = HHI_VID_PLL_CLK_DIV,
+			.shift   = 15,
+			.width   = 1,
+		},
 		.sel = {
 			.reg_off = HHI_VID_PLL_CLK_DIV,
 			.shift   = 16,
@@ -1975,7 +1980,7 @@ static struct clk_regmap gxbb_vid_pll_div = {
 	},
 	.hw.init = &(struct clk_init_data) {
 		.name = "vid_pll_div",
-		.ops = &meson_vid_pll_div_ro_ops,
+		.ops = &meson_vid_pll_div_ops,
 		.parent_data = &(const struct clk_parent_data) {
 			/*
 			 * Note:
@@ -1988,7 +1993,7 @@ static struct clk_regmap gxbb_vid_pll_div = {
 			.index = -1,
 		},
 		.num_parents = 1,
-		.flags = CLK_SET_RATE_PARENT | CLK_GET_RATE_NOCACHE,
+		.flags = CLK_GET_RATE_NOCACHE,
 	},
 };
 

-- 
2.56.1



_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
